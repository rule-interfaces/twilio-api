public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Intelligence {
    @Coded(keys: .snake)
    public struct ConversationListItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: Twilio.Intelligence.ConversationListItem.Status
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("intelligenceConfigurationIds")
        public var intelligenceConfigurationIds: [String]
        @Named("conversationConfigurationId")
        public var conversationConfigurationId: String
        public var channels: [Twilio.Intelligence.ConversationListItem.Channels]
        @Named("channelIds")
        public var channelIds: [String]
        public var participants: [Twilio.Intelligence.Participant]
        @Named("operatorResultIds")
        public var operatorResultIds: [String]
        @Named("accountId")
        public var accountId: String?
        public var name: String?

        public init(
            id: String,
            status: Twilio.Intelligence.ConversationListItem.Status,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            intelligenceConfigurationIds: [String],
            conversationConfigurationId: String,
            channels: [Twilio.Intelligence.ConversationListItem.Channels],
            channelIds: [String],
            participants: [Twilio.Intelligence.Participant],
            operatorResultIds: [String],
            accountId: String? = nil,
            name: String? = nil
        ) {
            self.id = id
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.intelligenceConfigurationIds = intelligenceConfigurationIds
            self.conversationConfigurationId = conversationConfigurationId
            self.channels = channels
            self.channelIds = channelIds
            self.participants = participants
            self.operatorResultIds = operatorResultIds
            self.accountId = accountId
            self.name = name
        }
    }
}

extension Twilio.Intelligence.ConversationListItem.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            case "CLOSED": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .closed: "CLOSED"
        case .other(let value): value
        }
    }
}

extension Twilio.Intelligence.ConversationListItem.Channels {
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

extension Twilio.Intelligence.ConversationListItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case closed
        case other(String)
    }
}

extension Twilio.Intelligence.ConversationListItem {
    public enum Channels: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
