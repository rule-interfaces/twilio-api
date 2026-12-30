public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BasicAuthProfile: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Twilio.Webhooks.BasicAuthProfile.TypeValue
        @Named("friendlyName")
        public var friendlyName: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var username: String
        public var password: String?

        public init(
            id: String,
            friendlyName: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            username: String,
            password: String? = nil
        ) {
            self.id = id
            self.friendlyName = friendlyName
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.username = username
            self.password = password
            self.type = .basic
        }

        private init(
            id: String,
            type: Twilio.Webhooks.BasicAuthProfile.TypeValue,
            friendlyName: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            username: String,
            password: String?
        ) {
            self.id = id
            self.type = type
            self.friendlyName = friendlyName
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.username = username
            self.password = password
        }
    }
}

extension Twilio.Webhooks.BasicAuthProfile.TypeValue {
    public var description: String { rawValue }
}

extension Twilio.Webhooks.BasicAuthProfile {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case basic = "BASIC"
    }
}
