public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Flex {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1InteractionChannel: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var interactionSid: String?
        public var type: Twilio.Flex.V1InteractionChannel.TypeValue?
        public var status: Twilio.Flex.V1InteractionChannel.Status?
        public var errorCode: Int64?
        public var errorMessage: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?

        public init(
            sid: String? = nil,
            interactionSid: String? = nil,
            type: Twilio.Flex.V1InteractionChannel.TypeValue? = nil,
            status: Twilio.Flex.V1InteractionChannel.Status? = nil,
            errorCode: Int64? = nil,
            errorMessage: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil
        ) {
            self.sid = sid
            self.interactionSid = interactionSid
            self.type = type
            self.status = status
            self.errorCode = errorCode
            self.errorMessage = errorMessage
            self.url = url
            self.links = links
        }
    }
}

extension Twilio.Flex.V1InteractionChannel.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "voice": .voice
            case "sms": .sms
            case "email": .email
            case "web": .web
            case "whatsapp": .whatsapp
            case "chat": .chat
            case "messenger": .messenger
            case "gbm": .gbm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .voice: "voice"
        case .sms: "sms"
        case .email: "email"
        case .web: "web"
        case .whatsapp: "whatsapp"
        case .chat: "chat"
        case .messenger: "messenger"
        case .gbm: "gbm"
        case .other(let value): value
        }
    }
}

extension Twilio.Flex.V1InteractionChannel.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "setup": .setup
            case "active": .active
            case "failed": .failed
            case "closed": .closed
            case "inactive": .inactive
            case "pause": .pause
            case "transfer": .transfer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .setup: "setup"
        case .active: "active"
        case .failed: "failed"
        case .closed: "closed"
        case .inactive: "inactive"
        case .pause: "pause"
        case .transfer: "transfer"
        case .other(let value): value
        }
    }
}

extension Twilio.Flex.V1InteractionChannel {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case voice
        case sms
        case email
        case web
        case whatsapp
        case chat
        case messenger
        case gbm
        case other(String)
    }
}

extension Twilio.Flex.V1InteractionChannel {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case setup
        case active
        case failed
        case closed
        case inactive
        case pause
        case transfer
        case other(String)
    }
}
