
require "capybara/rspec"
require "selenium-webdriver"

Capybara.server_host = "0.0.0.0"

if ENV["CAPYBARA_SERVER_PORT"]
  Capybara.server_port = ENV["CAPYBARA_SERVER_PORT"].to_i

  Capybara.app_host = "http://rails-app:#{ENV["CAPYBARA_SERVER_PORT"]}"

  Capybara.register_driver :remote_chrome do |app|
    options = Selenium::WebDriver::Chrome::Options.new
    options.add_argument("--headless")
    options.add_argument("--window-size=1400,1400")

    Capybara::Selenium::Driver.new(
      app,
      browser: :remote,
      url: "http://#{ENV.fetch("SELENIUM_HOST")}:4444",
      options: options
    )
  end

  Capybara.default_driver = :remote_chrome
  Capybara.javascript_driver = :remote_chrome
else
  Capybara.register_driver :headless_chrome do |app|
    options = Selenium::WebDriver::Chrome::Options.new
    options.add_argument("--headless")
    options.add_argument("--window-size=1400,1400")

    Capybara::Selenium::Driver.new(
      app,
      browser: :chrome,
      options: options
    )
  end

  Capybara.default_driver = :headless_chrome
  Capybara.javascript_driver = :headless_chrome
end
