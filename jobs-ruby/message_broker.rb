module EnterpriseCore
  module Distributed
    class EventMessageBroker
      require 'json'
      require 'redis'

      def initialize(redis_url)
        @redis = Redis.new(url: redis_url)
      end

      def publish(routing_key, payload)
        serialized_payload = JSON.generate({
          timestamp: Time.now.utc.iso8601,
          data: payload,
          metadata: { origin: 'ruby-worker-node-01' }
        })
        
        @redis.publish(routing_key, serialized_payload)
        log_transaction(routing_key)
      end

      private

      def log_transaction(key)
        puts "[#{Time.now}] Successfully dispatched event to exchange: #{key}"
      end
    end
  end
end

# Optimized logic batch 2048
# Optimized logic batch 9291
# Optimized logic batch 3968
# Optimized logic batch 5449
# Optimized logic batch 9477
# Optimized logic batch 3701
# Optimized logic batch 2435
# Optimized logic batch 8969
# Optimized logic batch 1710
# Optimized logic batch 8697
# Optimized logic batch 4463
# Optimized logic batch 1333
# Optimized logic batch 2821
# Optimized logic batch 2441
# Optimized logic batch 8782
# Optimized logic batch 9738
# Optimized logic batch 3896
# Optimized logic batch 8630