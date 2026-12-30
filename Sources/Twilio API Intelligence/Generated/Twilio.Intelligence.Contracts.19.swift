public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Twilio_API_Intelligence_Types

extension TwilioIntelligenceContracts.API.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Conversations: Conversations.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: TwilioIntelligenceContracts.API.V3.Conversations.Request.ListQuery
            ) async throws(Twilio.Intelligence.Failure) -> TwilioIntelligenceContracts.API.V3.Conversations.Reply.List
            func get(id: String) async throws(Twilio.Intelligence.Failure) -> TwilioIntelligenceContracts.API.V3.Conversations.Reply.Get
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.Conversations: HTTP.Interface {}

extension TwilioIntelligenceContracts.API.V3.Conversations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/Conversations"
        HTTP.Query.form(TwilioIntelligenceContracts.API.V3.Conversations.Request.ListQuery.self)
    }
}

extension TwilioIntelligenceContracts.API.V3.Conversations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/Conversations"
        \.id
    }
}

extension TwilioIntelligenceContracts.API.V3.Conversations {
    public enum Request {}
}

extension TwilioIntelligenceContracts.API.V3.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?
        @Named("createdAtBefore")
        public var createdAtBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdAtAfter")
        public var createdAtAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: TwilioIntelligenceContracts.API.V3.Conversations.Request.ListQuery.Status?
        @Named("channelId")
        public var channelId: String?
        public var channels: [TwilioIntelligenceContracts.API.V3.Conversations.Request.ListQuery.Channels]?
        @Named("conversationConfigurationId")
        public var conversationConfigurationId: String?
        @Named("intelligenceConfigurationIds")
        public var intelligenceConfigurationIds: [String]?
        @Named("operatorIds")
        public var operatorIds: [String]?

        public init(
            pageSize: Int64? = nil,
            pageToken: String? = nil,
            createdAtBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdAtAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: TwilioIntelligenceContracts.API.V3.Conversations.Request.ListQuery.Status? = nil,
            channelId: String? = nil,
            channels: [TwilioIntelligenceContracts.API.V3.Conversations.Request.ListQuery.Channels]? = nil,
            conversationConfigurationId: String? = nil,
            intelligenceConfigurationIds: [String]? = nil,
            operatorIds: [String]? = nil
        ) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.createdAtBefore = createdAtBefore
            self.createdAtAfter = createdAtAfter
            self.status = status
            self.channelId = channelId
            self.channels = channels
            self.conversationConfigurationId = conversationConfigurationId
            self.intelligenceConfigurationIds = intelligenceConfigurationIds
            self.operatorIds = operatorIds
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.Conversations {
    public enum Reply {}
}

extension TwilioIntelligenceContracts.API.V3.Conversations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var items: [Twilio.Intelligence.ConversationListItem]
        public var meta: TwilioIntelligenceContracts.API.V3.Conversations.Reply.List.Meta

        public init(items: [Twilio.Intelligence.ConversationListItem], meta: TwilioIntelligenceContracts.API.V3.Conversations.Reply.List.Meta) {
            self.items = items
            self.meta = meta
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.Conversations.Reply {
    @Coded(keys: .snake)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: TwilioIntelligenceContracts.API.V3.Conversations.Reply.Get.Status
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("intelligenceConfigurationIds")
        public var intelligenceConfigurationIds: [String]
        @Named("conversationConfigurationId")
        public var conversationConfigurationId: String
        public var channels: [TwilioIntelligenceContracts.API.V3.Conversations.Reply.Get.Channels]
        @Named("channelIds")
        public var channelIds: [String]
        public var participants: [Twilio.Intelligence.Participant]
        public var communications: [Twilio.Intelligence.Communication]
        @Named("operatorResultIds")
        public var operatorResultIds: [String]
        @Named("accountId")
        public var accountId: String?
        public var name: String?

        public init(
            id: String,
            status: TwilioIntelligenceContracts.API.V3.Conversations.Reply.Get.Status,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            intelligenceConfigurationIds: [String],
            conversationConfigurationId: String,
            channels: [TwilioIntelligenceContracts.API.V3.Conversations.Reply.Get.Channels],
            channelIds: [String],
            participants: [Twilio.Intelligence.Participant],
            communications: [Twilio.Intelligence.Communication],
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
            self.communications = communications
            self.operatorResultIds = operatorResultIds
            self.accountId = accountId
            self.name = name
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.Conversations.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension TwilioIntelligenceContracts.API.V3.Conversations.Request.ListQuery.Channels {
    public var description: String { rawValue }
}

extension TwilioIntelligenceContracts.API.V3.Conversations.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active = "ACTIVE"
        case inactive = "INACTIVE"
        case closed = "CLOSED"
    }
}

extension TwilioIntelligenceContracts.API.V3.Conversations.Request.ListQuery {
    public enum Channels: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case voice = "VOICE"
        case sms = "SMS"
        case rcs = "RCS"
        case email = "EMAIL"
        case whatsapp = "WHATSAPP"
        case chat = "CHAT"
        case api = "API"
        case system = "SYSTEM"
    }
}

extension TwilioIntelligenceContracts.API.V3.Conversations.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var key: String
        @Named("pageSize")
        public var pageSize: Int64
        @Named("previousToken")
        public var previousToken: String?
        @Named("nextToken")
        public var nextToken: String?

        public init(key: String, pageSize: Int64, previousToken: String? = nil, nextToken: String? = nil) {
            self.key = key
            self.pageSize = pageSize
            self.previousToken = previousToken
            self.nextToken = nextToken
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.Conversations.Reply.Get.Status {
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

extension TwilioIntelligenceContracts.API.V3.Conversations.Reply.Get.Channels {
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

extension TwilioIntelligenceContracts.API.V3.Conversations.Reply.Get {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case closed
        case other(String)
    }
}

extension TwilioIntelligenceContracts.API.V3.Conversations.Reply.Get {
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
