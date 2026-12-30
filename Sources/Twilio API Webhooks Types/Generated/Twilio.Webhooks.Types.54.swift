public import JSON
public import JSON_Macros

extension Twilio.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NoCredentials: Hashable, Sendable, JSON.Coded {
        public let scheme: Twilio.Webhooks.NoCredentials.Scheme

        public init() {
            self.scheme = .none
        }

        private init(scheme: Twilio.Webhooks.NoCredentials.Scheme) {
            self.scheme = scheme
        }
    }
}

extension Twilio.Webhooks.NoCredentials.Scheme {
    public var description: String { rawValue }
}

extension Twilio.Webhooks.NoCredentials {
    public enum Scheme: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case none = "NONE"
    }
}
