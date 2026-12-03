# frozen_string_literal: true

# Makes Cucumber's --retry easy to spot in the log. With parallel processes the
# output is mixed together, and a passing retry of a Scenario Outline example
# prints only its table row, so it's hard to tell what was retried.
#
# This prints a clearly marked line (with the process number) when a scenario
# fails, when it is retried, and when a retry passes, plus a summary at the end
# of each process's run. Search the log for "[cucumber-retry]".
module RetryReport
  PROCESS = ENV['TEST_ENV_NUMBER'].to_s.empty? ? '1' : ENV['TEST_ENV_NUMBER']
  TAG = '[cucumber-retry]'
  # ANSI colors; set NO_COLOR=1 to turn them off. The tag itself stays plain so
  # searching the log for "[cucumber-retry]" still works.
  COLORS = { red: 31, green: 32, yellow: 33, cyan: 36 }.freeze

  @attempts = Hash.new(0)
  @results = {}

  class << self
    attr_reader :attempts, :results

    def key(scenario)
      "#{scenario.location} # #{scenario.name}"
    end

    def say(message, color = nil)
      message = "\e[1;#{COLORS[color]}m#{message}\e[0m" if color && ENV['NO_COLOR'].to_s.empty?
      $stdout.puts("#{TAG} [process #{PROCESS}] #{message}")
      $stdout.flush
    end

    def summary
      flaky = results.select { |_, status| status == :flaky }.keys
      failed = results.select { |_, status| status == :failed }.keys
      return if flaky.empty? && failed.empty?

      say('=' * 70, :cyan)
      say("Retry summary for process #{PROCESS}", :cyan)
      unless flaky.empty?
        say("Passed on retry (flaky): #{flaky.size}", :yellow)
        flaky.each { |k| say("  #{k} (attempts: #{attempts[k]})", :yellow) }
      end
      unless failed.empty?
        say("Failed on every attempt: #{failed.size}", :red)
        failed.each { |k| say("  #{k} (attempts: #{attempts[k]})", :red) }
      end
      say('=' * 70, :cyan)
    end
  end
end

Before do |scenario|
  key = RetryReport.key(scenario)
  attempt = RetryReport.attempts[key] += 1
  RetryReport.say("RETRYING (attempt #{attempt}): #{key}", :yellow) if attempt > 1
end

After do |scenario|
  key = RetryReport.key(scenario)
  attempt = RetryReport.attempts[key]
  if scenario.failed?
    RetryReport.results[key] = :failed
    RetryReport.say("FAILED (attempt #{attempt}): #{key}", :red)
  elsif attempt > 1
    RetryReport.results[key] = :flaky
    RetryReport.say("PASSED ON RETRY (attempt #{attempt}): #{key}", :green)
  end
end

AfterAll { RetryReport.summary }
