import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Memory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Participant: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var address: String
        public var channel: Twilio.Memory.Participant.Channel
        public var type: Twilio.Memory.Participant.TypeValue?
        @Named("profileId")
        public var profileId: String?

        public init(id: String, name: String, address: String, channel: Twilio.Memory.Participant.Channel, type: Twilio.Memory.Participant.TypeValue? = nil, profileId: String? = nil) {
            self.id = id
            self.name = name
            self.address = address
            self.channel = channel
            self.type = type
            self.profileId = profileId
        }
    }
}

extension Twilio.Memory.Participant.TypeValue {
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

extension Twilio.Memory.Participant.Channel {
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

extension Twilio.Memory.Participant {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case humanAgent
        case customer
        case aiAgent
        case agent
        case unknown
        case other(String)
    }
}

extension Twilio.Memory.Participant {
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
