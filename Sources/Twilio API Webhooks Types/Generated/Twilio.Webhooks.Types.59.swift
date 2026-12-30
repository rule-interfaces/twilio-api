public import JSON
public import JSON_Macros

extension Twilio.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BasicCredentials: Hashable, Sendable, JSON.Coded {
        public let scheme: Twilio.Webhooks.BasicCredentials.Scheme
        public var username: String
        public var password: String?

        public init(username: String, password: String? = nil) {
            self.username = username
            self.password = password
            self.scheme = .basic
        }

        private init(scheme: Twilio.Webhooks.BasicCredentials.Scheme, username: String, password: String?) {
            self.scheme = scheme
            self.username = username
            self.password = password
        }
    }
}

extension Twilio.Webhooks.BasicCredentials.Scheme {
    public var description: String { rawValue }
}

extension Twilio.Webhooks.BasicCredentials {
    public enum Scheme: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case basic = "BASIC"
    }
}
