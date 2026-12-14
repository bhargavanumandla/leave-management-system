require "redis"


REDIS = Redis.new(url: ENV.fetch("REDIS_URL", "redis://localhost:6379/0"))

THROTTLE_TIME_WINDOW = 1 * 20
THROTTLE_MAX_REQUESTS = 20

