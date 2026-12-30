public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Memory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Communication: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var content: Twilio.Memory.CommunicationContent
        public var author: Twilio.Memory.Participant
        public var recipients: [Twilio.Memory.Communication.Recipients]
        @Named("channelId")
        public var channelId: String?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            content: Twilio.Memory.CommunicationContent,
            author: Twilio.Memory.Participant,
            recipients: [Twilio.Memory.Communication.Recipients],
            channelId: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.content = content
            self.author = author
            self.recipients = recipients
            self.channelId = channelId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Twilio.Memory.Communication.Recipients.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HUMAN_AGENT": .humanAgent
            case "CUSTOMER": .customer
            case "AI_AGENT": .aiAgent
            case "AGENT": .agent
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .humanAgent: "HUMAN_AGENT"
        case .customer: "CUSTOMER"
        case .aiAgent: "AI_AGENT"
        case .agent: "AGENT"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Twilio.Memory.Communication.Recipients.Channel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VOICE": .voice
            case "SMS": .sms
            case "RCS": .rcs
            case "EMAIL": .email
            case "WHATSAPP": .whatsapp
            case "CHAT": .chat
            case "API": .api
            case "SYSTEM": .system
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .voice: "VOICE"
        case .sms: "SMS"
        case .rcs: "RCS"
        case .email: "EMAIL"
        case .whatsapp: "WHATSAPP"
        case .chat: "CHAT"
        case .api: "API"
        case .system: "SYSTEM"
        case .other(let value): value
        }
    }
}

extension Twilio.Memory.Communication.Recipients.DeliveryStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INITIATED": .initiated
            case "IN_PROGRESS": .inProgress
            case "DELIVERED": .delivered
            case "COMPLETED": .completed
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .initiated: "INITIATED"
        case .inProgress: "IN_PROGRESS"
        case .delivered: "DELIVERED"
        case .completed: "COMPLETED"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Twilio.Memory.Communication.Recipients {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case humanAgent
        case customer
        case aiAgent
        case agent
        case unknown
        case other(String)
    }
}

extension Twilio.Memory.Communication.Recipients {
    public enum Channel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case voice
        case sms
        case rcs
        case email
        case whatsapp
        case chat
        case api
        case system
        case other(String)
    }
}

extension Twilio.Memory.Communication.Recipients {
    public enum DeliveryStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case initiated
        case inProgress
        case delivered
        case completed
        case failed
        case other(String)
    }
}

extension Twilio.Memory.Communication {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Recipients: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var address: String
        public var channel: Twilio.Memory.Communication.Recipients.Channel
        public var type: Twilio.Memory.Communication.Recipients.TypeValue?
        @Named("profileId")
        public var profileId: String?
        @Named("deliveryStatus")
        public var deliveryStatus: Twilio.Memory.Communication.Recipients.DeliveryStatus?

        public init(
            id: String,
            name: String,
            address: String,
            channel: Twilio.Memory.Communication.Recipients.Channel,
            type: Twilio.Memory.Communication.Recipients.TypeValue? = nil,
            profileId: String? = nil,
            deliveryStatus: Twilio.Memory.Communication.Recipients.DeliveryStatus? = nil
        ) {
            self.id = id
            self.name = name
            self.address = address
            self.channel = channel
            self.type = type
            self.profileId = profileId
            self.deliveryStatus = deliveryStatus
        }
    }
}
