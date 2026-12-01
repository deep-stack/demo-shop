# The shop front, served from web/ for the Capybara specs, in headless Chrome.
require "capybara/rspec"
require "capybara/cuprite"
require "selenium-webdriver"

Capybara.app = Rack::Files.new(File.expand_path("../web", __dir__))
Capybara.server = :puma, { Silent: true }
Capybara.default_max_wait_time = 1

Capybara.register_driver(:cuprite) do |app|
  Capybara::Cuprite::Driver.new(app, headless: true, window_size: [1280, 800], browser_options: { "no-sandbox" => nil })
end

Capybara.register_driver(:selenium_chrome_headless) do |app|
  options = Selenium::WebDriver::Chrome::Options.new
  %w[--headless=new --no-sandbox --window-size=1280,800].each { |argument| options.add_argument(argument) }
  Capybara::Selenium::Driver.new(app, browser: :chrome, options: options)
end

# Capybara 3.40 clears every origin's cookies with origin "*", which newer Chrome refuses.
module ClearCookiesOnly
  private

  def execute_cdp(command, params = {})
    return super("Network.clearBrowserCookies") if command == "Storage.clearDataForOrigin" && params[:origin] == "*"

    super
  end
end
Capybara::Selenium::Driver::ChromeDriver.prepend(ClearCookiesOnly)

Capybara.default_driver = :cuprite
