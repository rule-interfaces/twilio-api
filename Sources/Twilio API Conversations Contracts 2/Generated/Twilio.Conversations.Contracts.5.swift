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
public import Twilio_API_Conversations_Types

extension TwilioConversationsContracts2.V2.Conversations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Participants: Participants.Interface, Sendable {
        public protocol Interface {
            func list(
                conversationId: String,
                _ query: TwilioConversationsContracts2.V2.Conversations.Participants.Request.ListQuery
            ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.Conversations.Participants.Reply.List
            func create(
                conversationId: String,
                _ request: TwilioConversationsContracts2.V2.Conversations.Participants.Request.Create
            ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.Conversations.Participants.Reply.Create
            func get(conversationId: String, id: String) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.Conversations.Participants.Reply.Get
            func update(
                conversationId: String,
                id: String,
                _ request: TwilioConversationsContracts2.V2.Conversations.Participants.Request.Update
            ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.Conversations.Participants.Reply.Update
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Participants: HTTP.Interface {}

extension TwilioConversationsContracts2.V2.Conversations.Participants.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Conversations"
        \.conversationId
        "Participants"
        HTTP.Query.form(TwilioConversationsContracts2.V2.Conversations.Participants.Request.ListQuery.self)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Participants.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Conversations"
        \.conversationId
        "Participants"
        HTTP.Body.json(TwilioConversationsContracts2.V2.Conversations.Participants.Request.Create.self)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Participants.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Conversations"
        \.conversationId
        "Participants"
        \.id
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Participants.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/Conversations"
        \.conversationId
        "Participants"
        \.id
        HTTP.Body.json(TwilioConversationsContracts2.V2.Conversations.Participants.Request.Update.self)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Participants {
    public enum Request {}
}

extension TwilioConversationsContracts2.V2.Conversations.Participants.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?

        public init(pageSize: Int64? = nil, pageToken: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Participants.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var addresses: [TwilioConversationsContracts2.V2.Conversations.Participants.Request.Create.Addresses]
        public var name: String?
        public var type: TwilioConversationsContracts2.V2.Conversations.Participants.Request.Create.TypeValue?
        @Named("profileId")
        public var profileId: String?

        public init(
            addresses: [TwilioConversationsContracts2.V2.Conversations.Participants.Request.Create.Addresses],
            name: String? = nil,
            type: TwilioConversationsContracts2.V2.Conversations.Participants.Request.Create.TypeValue? = nil,
            profileId: String? = nil
        ) {
            self.addresses = addresses
            self.name = name
            self.type = type
            self.profileId = profileId
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Participants.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var type: TwilioConversationsContracts2.V2.Conversations.Participants.Request.Update.TypeValue?
        @Named("profileId")
        public var profileId: String?
        public var addresses: [TwilioConversationsContracts2.V2.Conversations.Participants.Request.Update.Addresses]?

        public init(
            name: String? = nil,
            type: TwilioConversationsContracts2.V2.Conversations.Participants.Request.Update.TypeValue? = nil,
            profileId: String? = nil,
            addresses: [TwilioConversationsContracts2.V2.Conversations.Participants.Request.Update.Addresses]? = nil
        ) {
            self.name = name
            self.type = type
            self.profileId = profileId
            self.addresses = addresses
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Participants {
    public enum Reply {}
}

extension TwilioConversationsContracts2.V2.Conversations.Participants.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var participants: [TwilioConversationsContracts2.V2.Conversations.Participants.Reply.List.Participants]
        public var meta: TwilioConversationsContracts2.V2.Conversations.Participants.Reply.List.Meta

        public init(
            participants: [TwilioConversationsContracts2.V2.Conversations.Participants.Reply.List.Participants],
            meta: TwilioConversationsContracts2.V2.Conversations.Participants.Reply.List.Meta
        ) {
            self.participants = participants
            self.meta = meta
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Participants.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("conversationId")
        public var conversationId: String
        @Named("accountId")
        public var accountId: String
        public var name: String?
        public var type: TwilioConversationsContracts2.V2.Conversations.Participants.Reply.Create.TypeValue?
        @Named("profileId")
        public var profileId: String?
        public var addresses: [Twilio.Conversations.V2Address]?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            conversationId: String,
            accountId: String,
            name: String? = nil,
            type: TwilioConversationsContracts2.V2.Conversations.Participants.Reply.Create.TypeValue? = nil,
            profileId: String? = nil,
            addresses: [Twilio.Conversations.V2Address]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.conversationId = conversationId
            self.accountId = accountId
            self.name = name
            self.type = type
            self.profileId = profileId
            self.addresses = addresses
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Participants.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("conversationId")
        public var conversationId: String
        @Named("accountId")
        public var accountId: String
        public var name: String?
        public var type: TwilioConversationsContracts2.V2.Conversations.Participants.Reply.Get.TypeValue?
        @Named("profileId")
        public var profileId: String?
        public var addresses: [Twilio.Conversations.V2Address]?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            conversationId: String,
            accountId: String,
            name: String? = nil,
            type: TwilioConversationsContracts2.V2.Conversations.Participants.Reply.Get.TypeValue? = nil,
            profileId: String? = nil,
            addresses: [Twilio.Conversations.V2Address]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.conversationId = conversationId
            self.accountId = accountId
            self.name = name
            self.type = type
            self.profileId = profileId
            self.addresses = addresses
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Participants.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("conversationId")
        public var conversationId: String
        @Named("accountId")
        public var accountId: String
        public var name: String?
        public var type: TwilioConversationsContracts2.V2.Conversations.Participants.Reply.Update.TypeValue?
        @Named("profileId")
        public var profileId: String?
        public var addresses: [Twilio.Conversations.V2Address]?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            conversationId: String,
            accountId: String,
            name: String? = nil,
            type: TwilioConversationsContracts2.V2.Conversations.Participants.Reply.Update.TypeValue? = nil,
            profileId: String? = nil,
            addresses: [Twilio.Conversations.V2Address]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.conversationId = conversationId
            self.accountId = accountId
            self.name = name
            self.type = type
            self.profileId = profileId
            self.addresses = addresses
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Participants.Reply.List.Participants.TypeValue {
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

extension TwilioConversationsContracts2.V2.Conversations.Participants.Reply.List.Participants {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case humanAgent
        case customer
        case aiAgent
        case agent
        case unknown
        case other(String)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Participants.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Participants: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("conversationId")
        public var conversationId: String
        @Named("accountId")
        public var accountId: String
        public var name: String?
        public var type: TwilioConversationsContracts2.V2.Conversations.Participants.Reply.List.Participants.TypeValue?
        @Named("profileId")
        public var profileId: String?
        public var addresses: [Twilio.Conversations.V2Address]?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            conversationId: String,
            accountId: String,
            name: String? = nil,
            type: TwilioConversationsContracts2.V2.Conversations.Participants.Reply.List.Participants.TypeValue? = nil,
            profileId: String? = nil,
            addresses: [Twilio.Conversations.V2Address]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.conversationId = conversationId
            self.accountId = accountId
            self.name = name
            self.type = type
            self.profileId = profileId
            self.addresses = addresses
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Participants.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var key: String?
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("previousToken")
        public var previousToken: String?
        @Named("nextToken")
        public var nextToken: String?

        public init(key: String? = nil, pageSize: Int64? = nil, previousToken: String? = nil, nextToken: String? = nil) {
            self.key = key
            self.pageSize = pageSize
            self.previousToken = previousToken
            self.nextToken = nextToken
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Participants.Request.Create.TypeValue {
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

extension TwilioConversationsContracts2.V2.Conversations.Participants.Request.Create.Addresses.Channel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VOICE": .voice
            case "SMS": .sms
            case "RCS": .rcs
            case "EMAIL": .email
            case "WHATSAPP": .whatsapp
            case "CHAT": .chat
            case "VIDEO": .video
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
        case .video: "VIDEO"
        case .other(let value): value
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Participants.Request.Create.Addresses {
    public enum Channel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case voice
        case sms
        case rcs
        case email
        case whatsapp
        case chat
        case video
        case other(String)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Participants.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case humanAgent
        case customer
        case aiAgent
        case agent
        case unknown
        case other(String)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Participants.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Addresses: Hashable, Sendable, JSON.Coded {
        public var channel: TwilioConversationsContracts2.V2.Conversations.Participants.Request.Create.Addresses.Channel
        public var address: String
        @Named("channelId")
        public var channelId: String?

        public init(channel: TwilioConversationsContracts2.V2.Conversations.Participants.Request.Create.Addresses.Channel, address: String, channelId: String? = nil) {
            self.channel = channel
            self.address = address
            self.channelId = channelId
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Participants.Reply.Create.TypeValue {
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

extension TwilioConversationsContracts2.V2.Conversations.Participants.Reply.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case humanAgent
        case customer
        case aiAgent
        case agent
        case unknown
        case other(String)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Participants.Reply.Get.TypeValue {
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

extension TwilioConversationsContracts2.V2.Conversations.Participants.Reply.Get {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case humanAgent
        case customer
        case aiAgent
        case agent
        case unknown
        case other(String)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Participants.Request.Update.TypeValue {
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

extension TwilioConversationsContracts2.V2.Conversations.Participants.Request.Update.Addresses.Channel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VOICE": .voice
            case "SMS": .sms
            case "RCS": .rcs
            case "EMAIL": .email
            case "WHATSAPP": .whatsapp
            case "CHAT": .chat
            case "VIDEO": .video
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
        case .video: "VIDEO"
        case .other(let value): value
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Participants.Request.Update.Addresses {
    public enum Channel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case voice
        case sms
        case rcs
        case email
        case whatsapp
        case chat
        case video
        case other(String)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Participants.Request.Update {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case humanAgent
        case customer
        case aiAgent
        case agent
        case unknown
        case other(String)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Participants.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Addresses: Hashable, Sendable, JSON.Coded {
        public var channel: TwilioConversationsContracts2.V2.Conversations.Participants.Request.Update.Addresses.Channel
        public var address: String
        @Named("channelId")
        public var channelId: String?

        public init(channel: TwilioConversationsContracts2.V2.Conversations.Participants.Request.Update.Addresses.Channel, address: String, channelId: String? = nil) {
            self.channel = channel
            self.address = address
            self.channelId = channelId
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Participants.Reply.Update.TypeValue {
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

extension TwilioConversationsContracts2.V2.Conversations.Participants.Reply.Update {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case humanAgent
        case customer
        case aiAgent
        case agent
        case unknown
        case other(String)
    }
}
