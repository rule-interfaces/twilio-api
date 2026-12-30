import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionSetting: Hashable, Sendable, JSON.Coded {
        @Named("connectTimeoutMs")
        public var connectTimeoutMs: Int64
        @Named("readTimeoutMs")
        public var readTimeoutMs: Int64
        @Named("totalTimeoutMs")
        public var totalTimeoutMs: Int64?
        @Named("retryPolicy")
        public var retryPolicy: Twilio.Webhooks.RetryPolicy?

        public init(connectTimeoutMs: Int64, readTimeoutMs: Int64, totalTimeoutMs: Int64? = nil, retryPolicy: Twilio.Webhooks.RetryPolicy? = nil) {
            self.connectTimeoutMs = connectTimeoutMs
            self.readTimeoutMs = readTimeoutMs
            self.totalTimeoutMs = totalTimeoutMs
            self.retryPolicy = retryPolicy
        }
    }
}
