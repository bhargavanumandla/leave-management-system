require 'support/helpers/session_helpers'
require 'support/controller_helpers'
RSpec.configure do |config|
  config.include Features::SessionHelpers, type: :feature
  config.include ControllerHelpers, type: :controller
  Warden.test_mode!

  config.after do
    Warden.test_reset!
  end
end
