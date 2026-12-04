# frozen_string_literal: true

# Retry transient errors from the shared Jenkins Solr
# in Cucumber runs only. This hides an infrastructure problem rather than
# fixing it, so every retry is reported: under the scenario that needed it, and
# in a summary at the end of the run.
#
#   SOLR_TEST_RETRIES=0      turn retries off (default 2)
#   SOLR_TEST_RETRY_DELAY=1  seconds before the first retry, doubled each time
module SolrTestRetry
  MAX_RETRIES = Integer(ENV.fetch('SOLR_TEST_RETRIES', 2))
  BASE_DELAY = Float(ENV.fetch('SOLR_TEST_RETRY_DELAY', 1))
  RETRY_STATUSES = [502, 503, 504].freeze
  PROCESS = ENV['TEST_ENV_NUMBER'].to_s.empty? ? '1' : ENV['TEST_ENV_NUMBER']
  TAG = '[solr-retry]'
  # ANSI colors. The tag itself stays plain so searching the log for
  # "[solr-retry]" still works.
  COLORS = { red: 31, green: 32, cyan: 36 }.freeze

  @mutex = Mutex.new
  @events = []
  @run_id = 0
  @current = nil

  class << self
    # Solr calls for @javascript scenarios come from the app server thread, so
    # the current scenario is shared state rather than thread-local.
    def start_scenario(label)
      @mutex.synchronize { @current = { id: @run_id += 1, label: label } }
    end

    def finish_scenario
      @mutex.synchronize { @current = nil }
    end

    def current_id
      @mutex.synchronize { @current&.dig(:id) }
    end

    def record(request_context, failures, outcome)
      @mutex.synchronize do
        @events << {
          run_id: @current&.dig(:id),
          scenario: @current&.dig(:label) || '(outside a scenario)',
          request: describe_request(request_context),
          failures: failures,
          outcome: outcome
        }
      end
    end

    def events
      @mutex.synchronize { @events.dup }
    end

    def retryable?(error)
      return true if error.is_a?(RSolr::Error::ConnectionRefused)
      return false if error.is_a?(RSolr::Error::Timeout) # already waited the full timeout

      status = error.response && error.response[:status]
      status.nil? || RETRY_STATUSES.include?(status.to_i)
    end

    def describe_error(error)
      status = error.respond_to?(:response) && error.response && error.response[:status]
      status ? "HTTP #{status}" : error.class.name.split('::').last
    end

    def format(event)
      "#{event[:request]}: #{event[:failures].join(', ')} -> #{event[:outcome]}"
    end

    # Printed as it happens (from the app server thread for @javascript scenarios).
    def say(message, color)
      $stdout.puts("#{TAG} [process #{PROCESS}] \e[1;#{COLORS[color]}m#{message}\e[0m")
      $stdout.flush
    end

    # Never log the URI: it carries the Solr basic-auth credentials.
    def describe_request(request_context)
      params = request_context[:params] || {}
      detail = params[:id] || params['id'] || params[:qt] || params['qt']
      [request_context[:path], detail].compact.join(' ')
    end
  end

  module ClientPatch
    def execute(request_context)
      failures = []
      begin
        result = super
        if failures.any?
          SolrTestRetry.record(request_context, failures, 'recovered')
          SolrTestRetry.say("SUCCEEDED on retry #{failures.size}: #{SolrTestRetry.describe_request(request_context)}", :green)
        end
        result
      rescue RSolr::Error::Http, RSolr::Error::ConnectionRefused, RSolr::Error::Timeout => e
        request = SolrTestRetry.describe_request(request_context)
        error = SolrTestRetry.describe_error(e)
        if SolrTestRetry.retryable?(e) && failures.size < MAX_RETRIES
          failures << error
          delay = BASE_DELAY * (2**(failures.size - 1))
          SolrTestRetry.say("FAILED (#{error}): #{request} - retry #{failures.size} of #{MAX_RETRIES} in #{delay}s", :red)
          sleep delay
          retry
        end
        if failures.any?
          SolrTestRetry.record(request_context, failures + [error], 'still failed')
          SolrTestRetry.say("FAILED after #{failures.size} retries (#{error}): #{request}", :red)
        else
          SolrTestRetry.say("FAILED (#{error}, not retried): #{request}", :red)
        end
        raise
      end
    end
  end
end

# Always installed so failures are reported; SOLR_TEST_RETRIES=0 only stops the retries.
RSolr::Client.prepend(SolrTestRetry::ClientPatch)

Before do |scenario|
  SolrTestRetry.start_scenario("#{scenario.location} # #{scenario.name}")
end

After do
  run_id = SolrTestRetry.current_id
  retried = SolrTestRetry.events.select { |event| event[:run_id] == run_id }
  if retried.any?
    log "Solr retries in this scenario (shared Jenkins Solr, DACCESS-913):\n" +
        retried.map { |event| "  #{SolrTestRetry.format(event)}" }.join("\n")
  end
  SolrTestRetry.finish_scenario
end

AfterAll do
  events = SolrTestRetry.events
  next if events.empty?

  process = ENV['TEST_ENV_NUMBER'].to_s.empty? ? '' : " (process #{ENV['TEST_ENV_NUMBER']})"
  recovered = events.count { |event| event[:outcome] == 'recovered' }
  color = ->(text, code) { "\e[1;#{SolrTestRetry::COLORS[code]}m#{text}\e[0m" }
  lines = ["", color.("=" * 80, :cyan),
           color.("Solr retry summary#{process}: #{events.size} request(s) needed retries, ", :cyan) +
             color.("#{recovered} recovered", :green) + color.(", ", :cyan) +
             color.("#{events.size - recovered} still failed", :red),
           "Errors from the shared Jenkins Solr (DACCESS-913); 'recovered' passes depended on a retry.",
           color.("-" * 80, :cyan)]
  events.group_by { |event| event[:scenario] }.each do |scenario, scenario_events|
    lines << scenario
    scenario_events.each do |event|
      lines << color.("    #{SolrTestRetry.format(event)}", event[:outcome] == 'recovered' ? :green : :red)
    end
  end
  lines << color.("=" * 80, :cyan)
  puts lines.join("\n")
end
