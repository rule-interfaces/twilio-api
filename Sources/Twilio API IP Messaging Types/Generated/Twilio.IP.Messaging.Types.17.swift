public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.IP.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2ServiceUserBinding: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var serviceSid: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endpoint: String?
        public var identity: String?
        public var userSid: String?
        public var credentialSid: String?
        public var bindingType: Twilio.IP.Messaging.V2ServiceUserBinding.BindingType?
        public var messageTypes: [String]?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            serviceSid: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endpoint: String? = nil,
            identity: String? = nil,
            userSid: String? = nil,
            credentialSid: String? = nil,
            bindingType: Twilio.IP.Messaging.V2ServiceUserBinding.BindingType? = nil,
            messageTypes: [String]? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.serviceSid = serviceSid
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.endpoint = endpoint
            self.identity = identity
            self.userSid = userSid
            self.credentialSid = credentialSid
            self.bindingType = bindingType
            self.messageTypes = messageTypes
            self.url = url
        }
    }
}

extension Twilio.IP.Messaging.V2ServiceUserBinding.BindingType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gcm": .gcm
            case "apn": .apn
            case "fcm": .fcm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gcm: "gcm"
        case .apn: "apn"
        case .fcm: "fcm"
        case .other(let value): value
        }
    }
}

extension Twilio.IP.Messaging.V2ServiceUserBinding {
    public enum BindingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gcm
        case apn
        case fcm
        case other(String)
    }
}
