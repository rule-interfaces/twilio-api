import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostDigestAuthProfile: Hashable, Sendable, JSON.Coded {
        public let type: Twilio.Webhooks.PostDigestAuthProfile.TypeValue
        public var username: String
        public var password: String
        @Named("friendlyName")
        public var friendlyName: String?

        public init(username: String, password: String, friendlyName: String? = nil) {
            self.username = username
            self.password = password
            self.friendlyName = friendlyName
            self.type = .digest
        }

        private init(type: Twilio.Webhooks.PostDigestAuthProfile.TypeValue, username: String, password: String, friendlyName: String?) {
            self.type = type
            self.username = username
            self.password = password
            self.friendlyName = friendlyName
        }
    }
}

extension Twilio.Webhooks.PostDigestAuthProfile.TypeValue {
    public var description: String { rawValue }
}

extension Twilio.Webhooks.PostDigestAuthProfile {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case digest = "DIGEST"
    }
}
