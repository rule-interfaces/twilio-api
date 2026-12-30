public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Flex {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1FlexFlow: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sid: String?
        public var friendlyName: String?
        public var chatServiceSid: String?
        public var channelType: Twilio.Flex.V1FlexFlow.ChannelType?
        public var contactIdentity: String?
        public var enabled: Bool?
        public var integrationType: Twilio.Flex.V1FlexFlow.IntegrationType?
        public var integration: JSON?
        public var longLived: Bool?
        public var janitorEnabled: Bool?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            accountSid: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sid: String? = nil,
            friendlyName: String? = nil,
            chatServiceSid: String? = nil,
            channelType: Twilio.Flex.V1FlexFlow.ChannelType? = nil,
            contactIdentity: String? = nil,
            enabled: Bool? = nil,
            integrationType: Twilio.Flex.V1FlexFlow.IntegrationType? = nil,
            integration: JSON? = nil,
            longLived: Bool? = nil,
            janitorEnabled: Bool? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.accountSid = accountSid
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.sid = sid
            self.friendlyName = friendlyName
            self.chatServiceSid = chatServiceSid
            self.channelType = channelType
            self.contactIdentity = contactIdentity
            self.enabled = enabled
            self.integrationType = integrationType
            self.integration = integration
            self.longLived = longLived
            self.janitorEnabled = janitorEnabled
            self.url = url
        }
    }
}

extension Twilio.Flex.V1FlexFlow.ChannelType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "web": .web
            case "sms": .sms
            case "facebook": .facebook
            case "whatsapp": .whatsapp
            case "line": .line
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .web: "web"
        case .sms: "sms"
        case .facebook: "facebook"
        case .whatsapp: "whatsapp"
        case .line: "line"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension Twilio.Flex.V1FlexFlow.IntegrationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "studio": .studio
            case "external": .external
            case "task": .task
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .studio: "studio"
        case .external: "external"
        case .task: "task"
        case .other(let value): value
        }
    }
}

extension Twilio.Flex.V1FlexFlow {
    public enum ChannelType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case web
        case sms
        case facebook
        case whatsapp
        case line
        case custom
        case other(String)
    }
}

extension Twilio.Flex.V1FlexFlow {
    public enum IntegrationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case studio
        case external
        case task
        case other(String)
    }
}
