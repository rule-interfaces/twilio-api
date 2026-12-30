public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Conversations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1ServiceRole: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var chatServiceSid: String?
        public var friendlyName: String?
        public var type: Twilio.Conversations.V1ServiceRole.TypeValue?
        public var permissions: [String]?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            chatServiceSid: String? = nil,
            friendlyName: String? = nil,
            type: Twilio.Conversations.V1ServiceRole.TypeValue? = nil,
            permissions: [String]? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.chatServiceSid = chatServiceSid
            self.friendlyName = friendlyName
            self.type = type
            self.permissions = permissions
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.url = url
        }
    }
}

extension Twilio.Conversations.V1ServiceRole.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "conversation": .conversation
            case "service": .service
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .conversation: "conversation"
        case .service: "service"
        case .other(let value): value
        }
    }
}

extension Twilio.Conversations.V1ServiceRole {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case conversation
        case service
        case other(String)
    }
}
