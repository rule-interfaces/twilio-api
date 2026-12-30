public import JSON
public import JSON_Macros

extension Twilio.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostBasicCredentials: Hashable, Sendable, JSON.Coded {
        public let scheme: Twilio.Webhooks.PostBasicCredentials.Scheme
        public var username: String
        public var password: String

        public init(username: String, password: String) {
            self.username = username
            self.password = password
            self.scheme = .basic
        }

        private init(scheme: Twilio.Webhooks.PostBasicCredentials.Scheme, username: String, password: String) {
            self.scheme = scheme
            self.username = username
            self.password = password
        }
    }
}

extension Twilio.Webhooks.PostBasicCredentials.Scheme {
    public var description: String { rawValue }
}

extension Twilio.Webhooks.PostBasicCredentials {
    public enum Scheme: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case basic = "BASIC"
    }
}
