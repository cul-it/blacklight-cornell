# frozen_string_literal: true

require 'digest'
require 'fileutils'
require 'json'
require 'open-uri'

# Test-only. Pages like author-title browse ask Wikidata, id.loc.gov and DBpedia
# for extra data straight from the browser. Those services are slow or rate
# limited from CI, which made scenarios that check that data flaky. This
# injects external_requests_stub.js into every page so those calls get a saved
# response from features/external_responses/ instead.
#
# EXTERNAL_RESPONSES (env):
#   replay (default) - use saved responses; calls with none saved go live and
#                      are listed after the scenario so they can be recorded
#   record           - call the live services and save their responses
#   off              - don't stub anything (always live)
module ExternalRequestsStub
  HOSTS = %w[
    https://query.wikidata.org/
    https://id.loc.gov/
    https://dbpedia.org/
  ].freeze
  # Called by the Rails server (bento search), not the browser.
  SERVER_HOSTS = %w[https://digital.library.cornell.edu/].freeze
  DIR = File.expand_path('../external_responses', __dir__)
  TAG = '[external-stub]'
  # ANSI colors. The tag itself stays plain so searching the log for
  # "[external-stub]" still works.
  COLORS = { yellow: 33, blue: 34, cyan: 36 }.freeze
  STORE = '__externalRequestStub'

  class << self
    def mode
      @mode ||= ENV.fetch('EXTERNAL_RESPONSES', 'replay')
    end

    def enabled?
      %w[replay record].include?(mode)
    end

    def responses
      @responses ||= Dir[File.join(DIR, '*.json')].each_with_object({}) do |path, all|
        saved = JSON.parse(File.read(path))
        all[saved['key']] = saved['response']
      end
    end

    def script
      @script ||= begin
        config = { mode: mode, hosts: HOSTS, responses: mode == 'replay' ? responses : {} }
        File.read(File.expand_path('external_requests_stub.js', __dir__))
            .sub('__EXTERNAL_STUB_CONFIG__', JSON.generate(config))
      end
    end

    # The script is registered once per browser and then runs on every page load.
    def install(browser)
      @installed ||= ObjectSpace::WeakMap.new
      return if @installed[browser]

      browser.execute_cdp('Page.addScriptToEvaluateOnNewDocument', source: script)
      @installed[browser] = true
    end

    def collect(page)
      json = page.evaluate_script(<<~JS)
        (function () {
          try {
            var s = localStorage.getItem('#{STORE}');
            localStorage.removeItem('#{STORE}');
            return s;
          } catch (e) { return null; }
        })()
      JS
      json ? JSON.parse(json) : nil
    rescue StandardError
      nil
    end

    def save(key, response)
      host = key[%r{https?://([^/]+)}, 1].to_s
      path = File.join(DIR, "#{host}-#{Digest::SHA256.hexdigest(key)[0, 16]}.json")
      FileUtils.mkdir_p(DIR)
      File.write(path, "#{JSON.pretty_generate('key' => key, 'response' => response)}\n")
    end

    def say(message, color)
      $stdout.puts("#{TAG} \e[1;#{COLORS[color]}m#{message}\e[0m")
    end
  end

  # Same as the browser stub, but for URI.open calls made by the Rails server.
  module ServerPatch
    def open(name, *rest, &block)
      stub = ExternalRequestsStub
      return super unless stub.enabled? && name.to_s.start_with?(*SERVER_HOSTS)

      key = "GET #{name}"
      if stub.mode == 'replay' && stub.responses.key?(key)
        stub.say("🎥 used saved response: #{key[0, 150]}", :blue)
        return StringIO.new(JSON.generate(stub.responses[key]))
      end

      body = super.read
      if stub.mode == 'record'
        stub.save(key, JSON.parse(body))
        stub.say("💾 recorded new response: #{key[0, 150]}", :cyan)
      else
        stub.say("⚠️ no saved response, went live: #{key[0, 150]}", :yellow)
      end
      StringIO.new(body)
    end
  end
end

URI.singleton_class.prepend(ExternalRequestsStub::ServerPatch)

Before do
  next unless ExternalRequestsStub.enabled? && Capybara.current_driver == Capybara.javascript_driver

  ExternalRequestsStub.install(page.driver.browser)
end

After do |scenario|
  next unless ExternalRequestsStub.enabled? && Capybara.current_driver == Capybara.javascript_driver

  result = ExternalRequestsStub.collect(page)
  next unless result

  result['used'].to_a.each do |key|
    ExternalRequestsStub.say("🎥 used saved response: #{key[0, 150]}", :blue)
  end
  result['recorded'].to_h.each do |key, response|
    ExternalRequestsStub.save(key, response)
    ExternalRequestsStub.say("💾 recorded new response: #{key[0, 150]}", :cyan)
  end
  result['missed'].to_a.each do |key|
    ExternalRequestsStub.say("⚠️ no saved response, went live (#{scenario.location}): #{key[0, 150]}", :yellow)
  end
end
