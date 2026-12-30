public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Flex {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1InteractionChannelInteractionTransfer: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var instanceSid: String?
        public var accountSid: String?
        public var interactionSid: String?
        public var channelSid: String?
        public var executionSid: String?
        public var type: Twilio.Flex.V1InteractionChannelInteractionTransfer.TypeValue?
        public var status: Twilio.Flex.V1InteractionChannelInteractionTransfer.Status?
        public var from: String?
        public var to: String?
        public var noteSid: String?
        public var summarySid: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            sid: String? = nil,
            instanceSid: String? = nil,
            accountSid: String? = nil,
            interactionSid: String? = nil,
            channelSid: String? = nil,
            executionSid: String? = nil,
            type: Twilio.Flex.V1InteractionChannelInteractionTransfer.TypeValue? = nil,
            status: Twilio.Flex.V1InteractionChannelInteractionTransfer.Status? = nil,
            from: String? = nil,
            to: String? = nil,
            noteSid: String? = nil,
            summarySid: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.sid = sid
            self.instanceSid = instanceSid
            self.accountSid = accountSid
            self.interactionSid = interactionSid
            self.channelSid = channelSid
            self.executionSid = executionSid
            self.type = type
            self.status = status
            self.from = from
            self.to = to
            self.noteSid = noteSid
            self.summarySid = summarySid
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.url = url
        }
    }
}

extension Twilio.Flex.V1InteractionChannelInteractionTransfer.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "warm": .warm
            case "cold": .cold
            case "external": .external
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .warm: "warm"
        case .cold: "cold"
        case .external: "external"
        case .other(let value): value
        }
    }
}

extension Twilio.Flex.V1InteractionChannelInteractionTransfer.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "failed": .failed
            case "completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .failed: "failed"
        case .completed: "completed"
        case .other(let value): value
        }
    }
}

extension Twilio.Flex.V1InteractionChannelInteractionTransfer {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case warm
        case cold
        case external
        case other(String)
    }
}

extension Twilio.Flex.V1InteractionChannelInteractionTransfer {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case failed
        case completed
        case other(String)
    }
}
