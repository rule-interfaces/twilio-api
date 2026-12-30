public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Chat {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V3Channel: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var serviceSid: String?
        public var friendlyName: String?
        public var uniqueName: String?
        public var attributes: String?
        public var type: Twilio.Chat.V3Channel.TypeValue?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: String?
        public var membersCount: Int64?
        public var messagesCount: Int64?
        public var messagingServiceSid: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            serviceSid: String? = nil,
            friendlyName: String? = nil,
            uniqueName: String? = nil,
            attributes: String? = nil,
            type: Twilio.Chat.V3Channel.TypeValue? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: String? = nil,
            membersCount: Int64? = nil,
            messagesCount: Int64? = nil,
            messagingServiceSid: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.serviceSid = serviceSid
            self.friendlyName = friendlyName
            self.uniqueName = uniqueName
            self.attributes = attributes
            self.type = type
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.createdBy = createdBy
            self.membersCount = membersCount
            self.messagesCount = messagesCount
            self.messagingServiceSid = messagingServiceSid
            self.url = url
        }
    }
}

extension Twilio.Chat.V3Channel.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "public": .`public`
            case "private": .`private`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`public`: "public"
        case .`private`: "private"
        case .other(let value): value
        }
    }
}

extension Twilio.Chat.V3Channel {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case `private`
        case other(String)
    }
}
