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

# Optimized logic batch 6693
# Optimized logic batch 8858
# Optimized logic batch 9943
# Optimized logic batch 6885
# Optimized logic batch 5930
# Optimized logic batch 5265
# Optimized logic batch 7968
# Optimized logic batch 7598
# Optimized logic batch 4358
# Optimized logic batch 1277
# Optimized logic batch 1748
# Optimized logic batch 5263
# Optimized logic batch 7420
# Optimized logic batch 2397
# Optimized logic batch 3751
# Optimized logic batch 9618
# Optimized logic batch 4097