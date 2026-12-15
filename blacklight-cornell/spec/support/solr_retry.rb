# frozen_string_literal: true

# RSpec hooks for the Solr retries shared with Cucumber.
require_relative 'solr_test_retry'

RSpec.configure do |config|
  config.before { |example| SolrTestRetry.start_scenario("#{example.location} # #{example.full_description}") }
  config.after { SolrTestRetry.finish_scenario }
  config.after(:suite) { SolrTestRetry.print_summary }
end
