# frozen_string_literal: true

Capybara.default_normalize_ws = true

CHROME_PATH = '/usr/bin/chromium'
ENV['WD_CHROME_PATH'] = CHROME_PATH
require 'selenium/webdriver'
require 'tmpdir'
Selenium::WebDriver::Chrome.path = CHROME_PATH
Capybara.register_driver :chromium do |app|
  # Fresh profile dir per browser launch: a fixed dir is reused across runs, and a
  # crashed Chrome leaves Singleton* lock files that make every later launch exit
  # with "session not created: Chrome instance exited".
  user_data_dir = "--user-data-dir=#{Dir.mktmpdir("chrome-profile-#{ENV['TEST_ENV_NUMBER']}-")}"
  chrome_options = Selenium::WebDriver::Chrome::Options.new
  chrome_options.add_argument('--headless')
  chrome_options.add_argument('--no-sandbox')
  chrome_options.add_argument('--disable-dev-shm-usage')
  chrome_options.add_argument('--window-size=1400,1400')
  chrome_options.add_argument('--disable-gpu')
  chrome_options.add_argument(user_data_dir)
  chrome_options.add_argument('--disable-background-timer-throttling')
  chrome_options.add_argument('--disable-backgrounding-occluded-windows')
  chrome_options.add_argument('--disable-renderer-backgrounding')
  # Selenium's default read timeout is 60s; pages that block on a slow Solr
  # response under concurrent CI load can exceed that (Net::ReadTimeout).
  http_client = Selenium::WebDriver::Remote::Http::Default.new(open_timeout: 30, read_timeout: 120)
  Capybara::Selenium::Driver.new(
    app,
    browser: :chrome,
    options: chrome_options,
    http_client: http_client
  )
end

Capybara.javascript_driver = :chromium

RSpec.configure do |config|
  config.before(:each, type: :system) do
    driven_by :chromium
  end
end

Capybara.server = :puma, { Silent: true }
