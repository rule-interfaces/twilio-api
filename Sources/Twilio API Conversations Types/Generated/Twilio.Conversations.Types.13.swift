public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Conversations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1ServiceBinding: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var chatServiceSid: String?
        public var credentialSid: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endpoint: String?
        public var identity: String?
        public var bindingType: Twilio.Conversations.V1ServiceBinding.BindingType?
        public var messageTypes: [String]?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            chatServiceSid: String? = nil,
            credentialSid: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endpoint: String? = nil,
            identity: String? = nil,
            bindingType: Twilio.Conversations.V1ServiceBinding.BindingType? = nil,
            messageTypes: [String]? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.chatServiceSid = chatServiceSid
            self.credentialSid = credentialSid
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.endpoint = endpoint
            self.identity = identity
            self.bindingType = bindingType
            self.messageTypes = messageTypes
            self.url = url
        }
    }
}

extension Twilio.Conversations.V1ServiceBinding.BindingType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "apn": .apn
            case "gcm": .gcm
            case "fcm": .fcm
            case "twilsock": .twilsock
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .apn: "apn"
        case .gcm: "gcm"
        case .fcm: "fcm"
        case .twilsock: "twilsock"
        case .other(let value): value
        }
    }
}

extension Twilio.Conversations.V1ServiceBinding {
    public enum BindingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case apn
        case gcm
        case fcm
        case twilsock
        case other(String)
    }
}
