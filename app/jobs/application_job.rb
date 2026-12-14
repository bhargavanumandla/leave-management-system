class ApplicationJob < ActiveJob::Base
  include SidekiqAdapter
  queue_as :default
end




