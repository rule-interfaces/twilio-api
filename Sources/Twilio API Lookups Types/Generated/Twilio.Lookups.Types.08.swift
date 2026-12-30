public import JSON
public import JSON_Macros

extension Twilio.Lookups {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimitResponse: Hashable, Sendable, JSON.Coded {
        public var field: String?
        public var limit: Int32?
        public var bucket: String?
        public var owner: String?
        public var ttl: Int32?

        public init(field: String? = nil, limit: Int32? = nil, bucket: String? = nil, owner: String? = nil, ttl: Int32? = nil) {
            self.field = field
            self.limit = limit
            self.bucket = bucket
            self.owner = owner
            self.ttl = ttl
        }
    }
}
