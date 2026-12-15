# frozen_string_literal: true

# Cucumber hooks for the Solr retries shared with RSpec.
require_relative '../../spec/support/solr_test_retry'

Before do |scenario|
  SolrTestRetry.start_scenario("#{scenario.location} # #{scenario.name}")
end

After do
  run_id = SolrTestRetry.current_id
  retried = SolrTestRetry.events.select { |event| event[:run_id] == run_id }
  if retried.any?
    log "Retry Solr:\n" +
        retried.map { |event| "  #{SolrTestRetry.format(event)}" }.join("\n")
  end
  SolrTestRetry.finish_scenario
end

AfterAll { SolrTestRetry.print_summary }
