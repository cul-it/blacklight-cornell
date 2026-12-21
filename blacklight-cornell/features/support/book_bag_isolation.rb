# frozen_string_literal: true

require 'securerandom'

# Book bags live in a shared remote MySQL (BAG_MYSQL_HOST), keyed by the signed-in
# user's email. Every Cucumber run signs in as the same DEBUG_USER, so parallel
# processes, concurrent Jenkins builds and local runs all read, fill and empty the
# same bag.
#
# Give each Cucumber process its own bag by suffixing the bag name, then delete
# this process's bags when the run ends. Test-only; the app is unchanged.
module BookBagIsolation
  SUFFIX = "-cuke-#{SecureRandom.hex(4)}-#{ENV['TEST_ENV_NUMBER'].to_s.empty? ? '1' : ENV['TEST_ENV_NUMBER']}"

  module Patch
    def set_bagname(bagname)
      if bagname.present? && !bagname.to_s.end_with?(BookBagIsolation::SUFFIX)
        bagname = "#{bagname}#{BookBagIsolation::SUFFIX}"
      end
      super(bagname)
    end
  end

  def self.cleanup
    client = BookBag.new.connect
    # Covers the bag itself and its "-bm" bookmarks list.
    client.prepare('DELETE FROM book_bags WHERE bagname LIKE ?').execute("%#{SUFFIX}%")
  rescue StandardError => e
    warn "BookBagIsolation: could not clean up test bags (#{SUFFIX}): #{e.class}: #{e.message}"
  ensure
    # BookBag#disconnect doesn't close connections, so close this one ourselves
    # rather than leave it open on the shared MySQL server.
    client&.close
  end
end

BookBag.prepend(BookBagIsolation::Patch)

AfterAll do
  BookBagIsolation.cleanup
end
