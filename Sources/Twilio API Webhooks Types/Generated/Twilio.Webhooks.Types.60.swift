public import JSON
public import JSON_Macros

extension Twilio.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigestCredentials: Hashable, Sendable, JSON.Coded {
        public let scheme: Twilio.Webhooks.DigestCredentials.Scheme
        public var username: String
        public var password: String?

        public init(username: String, password: String? = nil) {
            self.username = username
            self.password = password
            self.scheme = .digest
        }

        private init(scheme: Twilio.Webhooks.DigestCredentials.Scheme, username: String, password: String?) {
            self.scheme = scheme
            self.username = username
            self.password = password
        }
    }
}

extension Twilio.Webhooks.DigestCredentials.Scheme {
    public var description: String { rawValue }
}

extension Twilio.Webhooks.DigestCredentials {
    public enum Scheme: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case digest = "DIGEST"
    }
}
