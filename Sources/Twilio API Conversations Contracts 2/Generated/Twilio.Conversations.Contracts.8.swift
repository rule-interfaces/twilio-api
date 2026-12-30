public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_API_Conversations_Types

extension TwilioConversationsContracts2.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Conversations: Conversations.Interface, Sendable {
        public protocol Interface {
            var actions: TwilioConversationsContracts2.V2.Conversations.Actions { get }
            var participants: TwilioConversationsContracts2.V2.Conversations.Participants { get }
            var communications: TwilioConversationsContracts2.V2.Conversations.Communications { get }
            var contexts: TwilioConversationsContracts2.V2.Conversations.Contexts { get }
            func list(_ query: TwilioConversationsContracts2.V2.Conversations.Request.ListQuery) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.Conversations.Reply.List
            func create(
                _ request: TwilioConversationsContracts2.V2.Conversations.Request.Create
            ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.Conversations.Reply.Create
            func get(conversationId: String) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.Conversations.Reply.Get
            func update(
                conversationId: String,
                _ request: TwilioConversationsContracts2.V2.Conversations.Request.Update
            ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.Conversations.Reply.Update
            func patch(
                conversationId: String,
                _ request: TwilioConversationsContracts2.V2.Conversations.Request.Patch
            ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.Conversations.Reply.Patch
            func delete(
                conversationId: String,
                _ headers: TwilioConversationsContracts2.V2.Conversations.Request.DeleteHeaders
            ) async throws(Twilio.Conversations.Failure)
                -> HTTP.Reply.Message<TwilioConversationsContracts2.V2.Conversations.Reply.DeleteHeaders, TwilioConversationsContracts2.V2.Conversations.Reply.Delete>
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations: HTTP.Interface {}

extension TwilioConversationsContracts2.V2.Conversations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Conversations"
        HTTP.Query.form(TwilioConversationsContracts2.V2.Conversations.Request.ListQuery.self)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Conversations"
        HTTP.Body.json(TwilioConversationsContracts2.V2.Conversations.Request.Create.self)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Conversations"
        \.conversationId
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/Conversations"
        \.conversationId
        HTTP.Body.json(TwilioConversationsContracts2.V2.Conversations.Request.Update.self)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Patch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v2/Conversations"
        \.conversationId
        HTTP.Body.json(TwilioConversationsContracts2.V2.Conversations.Request.Patch.self)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/Conversations"
        \.conversationId
        HTTP.Header.record(TwilioConversationsContracts2.V2.Conversations.Request.DeleteHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioConversationsContracts2.V2.Conversations.Reply.DeleteHeaders>,
                HTTP.Reply.JSON<TwilioConversationsContracts2.V2.Conversations.Reply.Delete.Codec>
            >,
            Twilio.Conversations.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioConversationsContracts2.V2.Conversations.Reply.DeleteHeaders.self),
                HTTP.Reply.JSON(TwilioConversationsContracts2.V2.Conversations.Reply.Delete.coder)
            ),
            or: Twilio.Conversations.Failure.refusal
        )
    }
}

extension TwilioConversationsContracts2.V2.Conversations {
    public enum Request {}
}

extension TwilioConversationsContracts2.V2.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var status: [TwilioConversationsContracts2.V2.Conversations.Request.ListQuery.Status]?
        @Named("channelId")
        public var channelId: String?
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?

        public init(status: [TwilioConversationsContracts2.V2.Conversations.Request.ListQuery.Status]? = nil, channelId: String? = nil, pageSize: Int64? = nil, pageToken: String? = nil) {
            self.status = status
            self.channelId = channelId
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("configurationId")
        public var configurationId: String?
        public var name: String?
        public var configuration: TwilioConversationsContracts2.V2.Conversations.Request.Create.Configuration?
        public var participants: [TwilioConversationsContracts2.V2.Conversations.Request.Create.Participants]?
        public var metadata: [String: String]?

        public init(
            configurationId: String? = nil,
            name: String? = nil,
            configuration: TwilioConversationsContracts2.V2.Conversations.Request.Create.Configuration? = nil,
            participants: [TwilioConversationsContracts2.V2.Conversations.Request.Create.Participants]? = nil,
            metadata: [String: String]? = nil
        ) {
            self.configurationId = configurationId
            self.name = name
            self.configuration = configuration
            self.participants = participants
            self.metadata = metadata
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var status: TwilioConversationsContracts2.V2.Conversations.Request.Update.Status
        public var name: String?
        public var metadata: [String: String]?

        public init(status: TwilioConversationsContracts2.V2.Conversations.Request.Update.Status, name: String? = nil, metadata: [String: String]? = nil) {
            self.status = status
            self.name = name
            self.metadata = metadata
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Patch: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var status: TwilioConversationsContracts2.V2.Conversations.Request.Patch.Status?
        public var configuration: TwilioConversationsContracts2.V2.Conversations.Request.Patch.Configuration?
        public var metadata: [String: String]?

        public init(
            name: String? = nil,
            status: TwilioConversationsContracts2.V2.Conversations.Request.Patch.Status? = nil,
            configuration: TwilioConversationsContracts2.V2.Conversations.Request.Patch.Configuration? = nil,
            metadata: [String: String]? = nil
        ) {
            self.name = name
            self.status = status
            self.configuration = configuration
            self.metadata = metadata
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations {
    public enum Reply {}
}

extension TwilioConversationsContracts2.V2.Conversations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var conversations: [TwilioConversationsContracts2.V2.Conversations.Reply.List.Conversations]
        public var meta: TwilioConversationsContracts2.V2.Conversations.Reply.List.Meta

        public init(conversations: [TwilioConversationsContracts2.V2.Conversations.Reply.List.Conversations], meta: TwilioConversationsContracts2.V2.Conversations.Reply.List.Meta) {
            self.conversations = conversations
            self.meta = meta
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("accountId")
        public var accountId: String
        @Named("configurationId")
        public var configurationId: String?
        public var status: TwilioConversationsContracts2.V2.Conversations.Reply.Create.Status?
        public var name: String?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var configuration: TwilioConversationsContracts2.V2.Conversations.Reply.Create.Configuration?
        public var metadata: [String: String]?
        public var participants: [Twilio.Conversations.V2Participant]?
        @Named("actionId")
        public var actionId: String?

        public init(
            id: String,
            accountId: String,
            configurationId: String? = nil,
            status: TwilioConversationsContracts2.V2.Conversations.Reply.Create.Status? = nil,
            name: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            configuration: TwilioConversationsContracts2.V2.Conversations.Reply.Create.Configuration? = nil,
            metadata: [String: String]? = nil,
            participants: [Twilio.Conversations.V2Participant]? = nil,
            actionId: String? = nil
        ) {
            self.id = id
            self.accountId = accountId
            self.configurationId = configurationId
            self.status = status
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.configuration = configuration
            self.metadata = metadata
            self.participants = participants
            self.actionId = actionId
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("accountId")
        public var accountId: String
        @Named("configurationId")
        public var configurationId: String?
        public var status: TwilioConversationsContracts2.V2.Conversations.Reply.Get.Status?
        public var name: String?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var configuration: TwilioConversationsContracts2.V2.Conversations.Reply.Get.Configuration?
        public var metadata: [String: String]?
        public var participants: [Twilio.Conversations.V2Participant]?
        @Named("actionId")
        public var actionId: String?

        public init(
            id: String,
            accountId: String,
            configurationId: String? = nil,
            status: TwilioConversationsContracts2.V2.Conversations.Reply.Get.Status? = nil,
            name: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            configuration: TwilioConversationsContracts2.V2.Conversations.Reply.Get.Configuration? = nil,
            metadata: [String: String]? = nil,
            participants: [Twilio.Conversations.V2Participant]? = nil,
            actionId: String? = nil
        ) {
            self.id = id
            self.accountId = accountId
            self.configurationId = configurationId
            self.status = status
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.configuration = configuration
            self.metadata = metadata
            self.participants = participants
            self.actionId = actionId
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("accountId")
        public var accountId: String
        @Named("configurationId")
        public var configurationId: String?
        public var status: TwilioConversationsContracts2.V2.Conversations.Reply.Update.Status?
        public var name: String?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var configuration: TwilioConversationsContracts2.V2.Conversations.Reply.Update.Configuration?
        public var metadata: [String: String]?
        public var participants: [Twilio.Conversations.V2Participant]?
        @Named("actionId")
        public var actionId: String?

        public init(
            id: String,
            accountId: String,
            configurationId: String? = nil,
            status: TwilioConversationsContracts2.V2.Conversations.Reply.Update.Status? = nil,
            name: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            configuration: TwilioConversationsContracts2.V2.Conversations.Reply.Update.Configuration? = nil,
            metadata: [String: String]? = nil,
            participants: [Twilio.Conversations.V2Participant]? = nil,
            actionId: String? = nil
        ) {
            self.id = id
            self.accountId = accountId
            self.configurationId = configurationId
            self.status = status
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.configuration = configuration
            self.metadata = metadata
            self.participants = participants
            self.actionId = actionId
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Patch: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("accountId")
        public var accountId: String
        @Named("configurationId")
        public var configurationId: String?
        public var status: TwilioConversationsContracts2.V2.Conversations.Reply.Patch.Status?
        public var name: String?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var configuration: TwilioConversationsContracts2.V2.Conversations.Reply.Patch.Configuration?
        public var metadata: [String: String]?
        public var participants: [Twilio.Conversations.V2Participant]?
        @Named("actionId")
        public var actionId: String?

        public init(
            id: String,
            accountId: String,
            configurationId: String? = nil,
            status: TwilioConversationsContracts2.V2.Conversations.Reply.Patch.Status? = nil,
            name: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            configuration: TwilioConversationsContracts2.V2.Conversations.Reply.Patch.Configuration? = nil,
            metadata: [String: String]? = nil,
            participants: [Twilio.Conversations.V2Participant]? = nil,
            actionId: String? = nil
        ) {
            self.id = id
            self.accountId = accountId
            self.configurationId = configurationId
            self.status = status
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.configuration = configuration
            self.metadata = metadata
            self.participants = participants
            self.actionId = actionId
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var operationId: String?
        public var retryAfter: Int64?
        public var location: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(operationId: String? = nil, retryAfter: Int64? = nil, location: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.operationId = operationId
            self.retryAfter = retryAfter
            self.location = location
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("statusUrl")
        public var statusUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var related: [String: String]?
        @Rest
        public var additional: [String: JSON]

        public init(statusUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>, related: [String: String]? = nil, additional: [String: JSON] = [:]) {
            self.statusUrl = statusUrl
            self.related = related
            self.additional = additional
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension TwilioConversationsContracts2.V2.Conversations.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active = "ACTIVE"
        case inactive = "INACTIVE"
        case closed = "CLOSED"
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Reply.List.Conversations.Status {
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

extension TwilioConversationsContracts2.V2.Conversations.Reply.List.Conversations.Configuration.ConversationGroupingType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GROUP_BY_PROFILE": .groupByProfile
            case "GROUP_BY_PARTICIPANT_ADDRESSES": .groupByParticipantAddresses
            case "GROUP_BY_PARTICIPANT_ADDRESSES_AND_CHANNEL_TYPE": .groupByParticipantAddressesAndChannelType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .groupByProfile: "GROUP_BY_PROFILE"
        case .groupByParticipantAddresses: "GROUP_BY_PARTICIPANT_ADDRESSES"
        case .groupByParticipantAddressesAndChannelType: "GROUP_BY_PARTICIPANT_ADDRESSES_AND_CHANNEL_TYPE"
        case .other(let value): value
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Reply.List.Conversations.Configuration {
    public enum ConversationGroupingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case groupByProfile
        case groupByParticipantAddresses
        case groupByParticipantAddressesAndChannelType
        case other(String)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Reply.List.Conversations {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case closed
        case other(String)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Reply.List.Conversations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Configuration: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String?
        public var description: String?
        @Named("conversationGroupingType")
        public var conversationGroupingType: TwilioConversationsContracts2.V2.Conversations.Reply.List.Conversations.Configuration.ConversationGroupingType?
        @Named("memoryStoreId")
        public var memoryStoreId: String?
        @Named("channelSettings")
        public var channelSettings: JSON?
        @Named("statusCallbacks")
        public var statusCallbacks: [Twilio.Conversations.V2StatusCallbackConfig]?
        @Named("intelligenceConfigurationIds")
        public var intelligenceConfigurationIds: [String]?
        @Named("traitExtractionStrategyIds")
        public var traitExtractionStrategyIds: [String]?
        @Named("observationExtractionStrategyIds")
        public var observationExtractionStrategyIds: [String]?
        @Named("memoryExtractionEnabled")
        public var memoryExtractionEnabled: Bool?
        @Named("redactionConfigurationId")
        public var redactionConfigurationId: String?
        @Named("conversationsV1Bridge")
        public var conversationsV1Bridge: Twilio.Conversations.V2ConversationsV1Bridge?

        public init(
            displayName: String? = nil,
            description: String? = nil,
            conversationGroupingType: TwilioConversationsContracts2.V2.Conversations.Reply.List.Conversations.Configuration.ConversationGroupingType? = nil,
            memoryStoreId: String? = nil,
            channelSettings: JSON? = nil,
            statusCallbacks: [Twilio.Conversations.V2StatusCallbackConfig]? = nil,
            intelligenceConfigurationIds: [String]? = nil,
            traitExtractionStrategyIds: [String]? = nil,
            observationExtractionStrategyIds: [String]? = nil,
            memoryExtractionEnabled: Bool? = nil,
            redactionConfigurationId: String? = nil,
            conversationsV1Bridge: Twilio.Conversations.V2ConversationsV1Bridge? = nil
        ) {
            self.displayName = displayName
            self.description = description
            self.conversationGroupingType = conversationGroupingType
            self.memoryStoreId = memoryStoreId
            self.channelSettings = channelSettings
            self.statusCallbacks = statusCallbacks
            self.intelligenceConfigurationIds = intelligenceConfigurationIds
            self.traitExtractionStrategyIds = traitExtractionStrategyIds
            self.observationExtractionStrategyIds = observationExtractionStrategyIds
            self.memoryExtractionEnabled = memoryExtractionEnabled
            self.redactionConfigurationId = redactionConfigurationId
            self.conversationsV1Bridge = conversationsV1Bridge
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conversations: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("accountId")
        public var accountId: String
        @Named("configurationId")
        public var configurationId: String?
        public var status: TwilioConversationsContracts2.V2.Conversations.Reply.List.Conversations.Status?
        public var name: String?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var configuration: TwilioConversationsContracts2.V2.Conversations.Reply.List.Conversations.Configuration?
        public var metadata: [String: String]?
        public var participants: [Twilio.Conversations.V2Participant]?
        @Named("actionId")
        public var actionId: String?

        public init(
            id: String,
            accountId: String,
            configurationId: String? = nil,
            status: TwilioConversationsContracts2.V2.Conversations.Reply.List.Conversations.Status? = nil,
            name: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            configuration: TwilioConversationsContracts2.V2.Conversations.Reply.List.Conversations.Configuration? = nil,
            metadata: [String: String]? = nil,
            participants: [Twilio.Conversations.V2Participant]? = nil,
            actionId: String? = nil
        ) {
            self.id = id
            self.accountId = accountId
            self.configurationId = configurationId
            self.status = status
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.configuration = configuration
            self.metadata = metadata
            self.participants = participants
            self.actionId = actionId
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Reply.List {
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

extension TwilioConversationsContracts2.V2.Conversations.Request.Create.Configuration.ConversationGroupingType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GROUP_BY_PROFILE": .groupByProfile
            case "GROUP_BY_PARTICIPANT_ADDRESSES": .groupByParticipantAddresses
            case "GROUP_BY_PARTICIPANT_ADDRESSES_AND_CHANNEL_TYPE": .groupByParticipantAddressesAndChannelType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .groupByProfile: "GROUP_BY_PROFILE"
        case .groupByParticipantAddresses: "GROUP_BY_PARTICIPANT_ADDRESSES"
        case .groupByParticipantAddressesAndChannelType: "GROUP_BY_PARTICIPANT_ADDRESSES_AND_CHANNEL_TYPE"
        case .other(let value): value
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Request.Create.Configuration.ChannelSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusTimeouts: Hashable, Sendable, JSON.Coded {
        public var closed: Int64
        public var inactive: Int64?

        public init(closed: Int64, inactive: Int64? = nil) {
            self.closed = closed
            self.inactive = inactive
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Request.Create.Configuration.StatusCallbacks.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "POST": .post
            case "GET": .get
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .post: "POST"
        case .get: "GET"
        case .other(let value): value
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Request.Create.Configuration.StatusCallbacks {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case post
        case get
        case other(String)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Request.Create.Configuration {
    public enum ConversationGroupingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case groupByProfile
        case groupByParticipantAddresses
        case groupByParticipantAddressesAndChannelType
        case other(String)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Request.Create.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelSettings: Hashable, Sendable, JSON.Coded {
        @Named("statusTimeouts")
        public var statusTimeouts: TwilioConversationsContracts2.V2.Conversations.Request.Create.Configuration.ChannelSettings.StatusTimeouts?

        public init(statusTimeouts: TwilioConversationsContracts2.V2.Conversations.Request.Create.Configuration.ChannelSettings.StatusTimeouts? = nil) {
            self.statusTimeouts = statusTimeouts
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Request.Create.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusCallbacks: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var method: TwilioConversationsContracts2.V2.Conversations.Request.Create.Configuration.StatusCallbacks.Method?

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, method: TwilioConversationsContracts2.V2.Conversations.Request.Create.Configuration.StatusCallbacks.Method? = nil) {
            self.url = url
            self.method = method
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Request.Create.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Workflows: Hashable, Sendable, JSON.Coded {
        @Named("flowId")
        public var flowId: String

        public init(flowId: String) {
            self.flowId = flowId
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Request.Create.Participants.TypeValue {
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

extension TwilioConversationsContracts2.V2.Conversations.Request.Create.Participants.Addresses.Channel {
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

extension TwilioConversationsContracts2.V2.Conversations.Request.Create.Participants.Addresses {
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

extension TwilioConversationsContracts2.V2.Conversations.Request.Create.Participants {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case humanAgent
        case customer
        case aiAgent
        case agent
        case unknown
        case other(String)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Request.Create.Participants {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Addresses: Hashable, Sendable, JSON.Coded {
        public var channel: TwilioConversationsContracts2.V2.Conversations.Request.Create.Participants.Addresses.Channel
        public var address: String
        @Named("channelId")
        public var channelId: String?

        public init(channel: TwilioConversationsContracts2.V2.Conversations.Request.Create.Participants.Addresses.Channel, address: String, channelId: String? = nil) {
            self.channel = channel
            self.address = address
            self.channelId = channelId
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Configuration: Hashable, Sendable, JSON.Coded {
        @Named("conversationGroupingType")
        public var conversationGroupingType: TwilioConversationsContracts2.V2.Conversations.Request.Create.Configuration.ConversationGroupingType?
        @Named("memoryStoreId")
        public var memoryStoreId: String?
        @Named("channelSettings")
        public var channelSettings: [String: TwilioConversationsContracts2.V2.Conversations.Request.Create.Configuration.ChannelSettings]?
        @Named("memoryExtractionEnabled")
        public var memoryExtractionEnabled: Bool?
        @Named("intelligenceConfigurationIds")
        public var intelligenceConfigurationIds: [String]?
        @Named("traitExtractionStrategyIds")
        public var traitExtractionStrategyIds: [String]?
        @Named("observationExtractionStrategyIds")
        public var observationExtractionStrategyIds: [String]?
        @Named("statusCallbacks")
        public var statusCallbacks: [TwilioConversationsContracts2.V2.Conversations.Request.Create.Configuration.StatusCallbacks]?
        public var workflows: [TwilioConversationsContracts2.V2.Conversations.Request.Create.Configuration.Workflows]?

        public init(
            conversationGroupingType: TwilioConversationsContracts2.V2.Conversations.Request.Create.Configuration.ConversationGroupingType? = nil,
            memoryStoreId: String? = nil,
            channelSettings: [String: TwilioConversationsContracts2.V2.Conversations.Request.Create.Configuration.ChannelSettings]? = nil,
            memoryExtractionEnabled: Bool? = nil,
            intelligenceConfigurationIds: [String]? = nil,
            traitExtractionStrategyIds: [String]? = nil,
            observationExtractionStrategyIds: [String]? = nil,
            statusCallbacks: [TwilioConversationsContracts2.V2.Conversations.Request.Create.Configuration.StatusCallbacks]? = nil,
            workflows: [TwilioConversationsContracts2.V2.Conversations.Request.Create.Configuration.Workflows]? = nil
        ) {
            self.conversationGroupingType = conversationGroupingType
            self.memoryStoreId = memoryStoreId
            self.channelSettings = channelSettings
            self.memoryExtractionEnabled = memoryExtractionEnabled
            self.intelligenceConfigurationIds = intelligenceConfigurationIds
            self.traitExtractionStrategyIds = traitExtractionStrategyIds
            self.observationExtractionStrategyIds = observationExtractionStrategyIds
            self.statusCallbacks = statusCallbacks
            self.workflows = workflows
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Participants: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var type: TwilioConversationsContracts2.V2.Conversations.Request.Create.Participants.TypeValue?
        @Named("profileId")
        public var profileId: String?
        public var addresses: [TwilioConversationsContracts2.V2.Conversations.Request.Create.Participants.Addresses]?

        public init(
            name: String? = nil,
            type: TwilioConversationsContracts2.V2.Conversations.Request.Create.Participants.TypeValue? = nil,
            profileId: String? = nil,
            addresses: [TwilioConversationsContracts2.V2.Conversations.Request.Create.Participants.Addresses]? = nil
        ) {
            self.name = name
            self.type = type
            self.profileId = profileId
            self.addresses = addresses
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Reply.Create.Status {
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

extension TwilioConversationsContracts2.V2.Conversations.Reply.Create.Configuration.ConversationGroupingType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GROUP_BY_PROFILE": .groupByProfile
            case "GROUP_BY_PARTICIPANT_ADDRESSES": .groupByParticipantAddresses
            case "GROUP_BY_PARTICIPANT_ADDRESSES_AND_CHANNEL_TYPE": .groupByParticipantAddressesAndChannelType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .groupByProfile: "GROUP_BY_PROFILE"
        case .groupByParticipantAddresses: "GROUP_BY_PARTICIPANT_ADDRESSES"
        case .groupByParticipantAddressesAndChannelType: "GROUP_BY_PARTICIPANT_ADDRESSES_AND_CHANNEL_TYPE"
        case .other(let value): value
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Reply.Create.Configuration {
    public enum ConversationGroupingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case groupByProfile
        case groupByParticipantAddresses
        case groupByParticipantAddressesAndChannelType
        case other(String)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Reply.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case closed
        case other(String)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Configuration: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String?
        public var description: String?
        @Named("conversationGroupingType")
        public var conversationGroupingType: TwilioConversationsContracts2.V2.Conversations.Reply.Create.Configuration.ConversationGroupingType?
        @Named("memoryStoreId")
        public var memoryStoreId: String?
        @Named("channelSettings")
        public var channelSettings: JSON?
        @Named("statusCallbacks")
        public var statusCallbacks: [Twilio.Conversations.V2StatusCallbackConfig]?
        @Named("intelligenceConfigurationIds")
        public var intelligenceConfigurationIds: [String]?
        @Named("traitExtractionStrategyIds")
        public var traitExtractionStrategyIds: [String]?
        @Named("observationExtractionStrategyIds")
        public var observationExtractionStrategyIds: [String]?
        @Named("memoryExtractionEnabled")
        public var memoryExtractionEnabled: Bool?
        @Named("redactionConfigurationId")
        public var redactionConfigurationId: String?
        @Named("conversationsV1Bridge")
        public var conversationsV1Bridge: Twilio.Conversations.V2ConversationsV1Bridge?

        public init(
            displayName: String? = nil,
            description: String? = nil,
            conversationGroupingType: TwilioConversationsContracts2.V2.Conversations.Reply.Create.Configuration.ConversationGroupingType? = nil,
            memoryStoreId: String? = nil,
            channelSettings: JSON? = nil,
            statusCallbacks: [Twilio.Conversations.V2StatusCallbackConfig]? = nil,
            intelligenceConfigurationIds: [String]? = nil,
            traitExtractionStrategyIds: [String]? = nil,
            observationExtractionStrategyIds: [String]? = nil,
            memoryExtractionEnabled: Bool? = nil,
            redactionConfigurationId: String? = nil,
            conversationsV1Bridge: Twilio.Conversations.V2ConversationsV1Bridge? = nil
        ) {
            self.displayName = displayName
            self.description = description
            self.conversationGroupingType = conversationGroupingType
            self.memoryStoreId = memoryStoreId
            self.channelSettings = channelSettings
            self.statusCallbacks = statusCallbacks
            self.intelligenceConfigurationIds = intelligenceConfigurationIds
            self.traitExtractionStrategyIds = traitExtractionStrategyIds
            self.observationExtractionStrategyIds = observationExtractionStrategyIds
            self.memoryExtractionEnabled = memoryExtractionEnabled
            self.redactionConfigurationId = redactionConfigurationId
            self.conversationsV1Bridge = conversationsV1Bridge
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Reply.Get.Status {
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

extension TwilioConversationsContracts2.V2.Conversations.Reply.Get.Configuration.ConversationGroupingType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GROUP_BY_PROFILE": .groupByProfile
            case "GROUP_BY_PARTICIPANT_ADDRESSES": .groupByParticipantAddresses
            case "GROUP_BY_PARTICIPANT_ADDRESSES_AND_CHANNEL_TYPE": .groupByParticipantAddressesAndChannelType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .groupByProfile: "GROUP_BY_PROFILE"
        case .groupByParticipantAddresses: "GROUP_BY_PARTICIPANT_ADDRESSES"
        case .groupByParticipantAddressesAndChannelType: "GROUP_BY_PARTICIPANT_ADDRESSES_AND_CHANNEL_TYPE"
        case .other(let value): value
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Reply.Get.Configuration {
    public enum ConversationGroupingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case groupByProfile
        case groupByParticipantAddresses
        case groupByParticipantAddressesAndChannelType
        case other(String)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Reply.Get {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case closed
        case other(String)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Configuration: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String?
        public var description: String?
        @Named("conversationGroupingType")
        public var conversationGroupingType: TwilioConversationsContracts2.V2.Conversations.Reply.Get.Configuration.ConversationGroupingType?
        @Named("memoryStoreId")
        public var memoryStoreId: String?
        @Named("channelSettings")
        public var channelSettings: JSON?
        @Named("statusCallbacks")
        public var statusCallbacks: [Twilio.Conversations.V2StatusCallbackConfig]?
        @Named("intelligenceConfigurationIds")
        public var intelligenceConfigurationIds: [String]?
        @Named("traitExtractionStrategyIds")
        public var traitExtractionStrategyIds: [String]?
        @Named("observationExtractionStrategyIds")
        public var observationExtractionStrategyIds: [String]?
        @Named("memoryExtractionEnabled")
        public var memoryExtractionEnabled: Bool?
        @Named("redactionConfigurationId")
        public var redactionConfigurationId: String?
        @Named("conversationsV1Bridge")
        public var conversationsV1Bridge: Twilio.Conversations.V2ConversationsV1Bridge?

        public init(
            displayName: String? = nil,
            description: String? = nil,
            conversationGroupingType: TwilioConversationsContracts2.V2.Conversations.Reply.Get.Configuration.ConversationGroupingType? = nil,
            memoryStoreId: String? = nil,
            channelSettings: JSON? = nil,
            statusCallbacks: [Twilio.Conversations.V2StatusCallbackConfig]? = nil,
            intelligenceConfigurationIds: [String]? = nil,
            traitExtractionStrategyIds: [String]? = nil,
            observationExtractionStrategyIds: [String]? = nil,
            memoryExtractionEnabled: Bool? = nil,
            redactionConfigurationId: String? = nil,
            conversationsV1Bridge: Twilio.Conversations.V2ConversationsV1Bridge? = nil
        ) {
            self.displayName = displayName
            self.description = description
            self.conversationGroupingType = conversationGroupingType
            self.memoryStoreId = memoryStoreId
            self.channelSettings = channelSettings
            self.statusCallbacks = statusCallbacks
            self.intelligenceConfigurationIds = intelligenceConfigurationIds
            self.traitExtractionStrategyIds = traitExtractionStrategyIds
            self.observationExtractionStrategyIds = observationExtractionStrategyIds
            self.memoryExtractionEnabled = memoryExtractionEnabled
            self.redactionConfigurationId = redactionConfigurationId
            self.conversationsV1Bridge = conversationsV1Bridge
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Request.Update.Status {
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

extension TwilioConversationsContracts2.V2.Conversations.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case closed
        case other(String)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Reply.Update.Status {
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

extension TwilioConversationsContracts2.V2.Conversations.Reply.Update.Configuration.ConversationGroupingType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GROUP_BY_PROFILE": .groupByProfile
            case "GROUP_BY_PARTICIPANT_ADDRESSES": .groupByParticipantAddresses
            case "GROUP_BY_PARTICIPANT_ADDRESSES_AND_CHANNEL_TYPE": .groupByParticipantAddressesAndChannelType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .groupByProfile: "GROUP_BY_PROFILE"
        case .groupByParticipantAddresses: "GROUP_BY_PARTICIPANT_ADDRESSES"
        case .groupByParticipantAddressesAndChannelType: "GROUP_BY_PARTICIPANT_ADDRESSES_AND_CHANNEL_TYPE"
        case .other(let value): value
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Reply.Update.Configuration {
    public enum ConversationGroupingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case groupByProfile
        case groupByParticipantAddresses
        case groupByParticipantAddressesAndChannelType
        case other(String)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Reply.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case closed
        case other(String)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Configuration: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String?
        public var description: String?
        @Named("conversationGroupingType")
        public var conversationGroupingType: TwilioConversationsContracts2.V2.Conversations.Reply.Update.Configuration.ConversationGroupingType?
        @Named("memoryStoreId")
        public var memoryStoreId: String?
        @Named("channelSettings")
        public var channelSettings: JSON?
        @Named("statusCallbacks")
        public var statusCallbacks: [Twilio.Conversations.V2StatusCallbackConfig]?
        @Named("intelligenceConfigurationIds")
        public var intelligenceConfigurationIds: [String]?
        @Named("traitExtractionStrategyIds")
        public var traitExtractionStrategyIds: [String]?
        @Named("observationExtractionStrategyIds")
        public var observationExtractionStrategyIds: [String]?
        @Named("memoryExtractionEnabled")
        public var memoryExtractionEnabled: Bool?
        @Named("redactionConfigurationId")
        public var redactionConfigurationId: String?
        @Named("conversationsV1Bridge")
        public var conversationsV1Bridge: Twilio.Conversations.V2ConversationsV1Bridge?

        public init(
            displayName: String? = nil,
            description: String? = nil,
            conversationGroupingType: TwilioConversationsContracts2.V2.Conversations.Reply.Update.Configuration.ConversationGroupingType? = nil,
            memoryStoreId: String? = nil,
            channelSettings: JSON? = nil,
            statusCallbacks: [Twilio.Conversations.V2StatusCallbackConfig]? = nil,
            intelligenceConfigurationIds: [String]? = nil,
            traitExtractionStrategyIds: [String]? = nil,
            observationExtractionStrategyIds: [String]? = nil,
            memoryExtractionEnabled: Bool? = nil,
            redactionConfigurationId: String? = nil,
            conversationsV1Bridge: Twilio.Conversations.V2ConversationsV1Bridge? = nil
        ) {
            self.displayName = displayName
            self.description = description
            self.conversationGroupingType = conversationGroupingType
            self.memoryStoreId = memoryStoreId
            self.channelSettings = channelSettings
            self.statusCallbacks = statusCallbacks
            self.intelligenceConfigurationIds = intelligenceConfigurationIds
            self.traitExtractionStrategyIds = traitExtractionStrategyIds
            self.observationExtractionStrategyIds = observationExtractionStrategyIds
            self.memoryExtractionEnabled = memoryExtractionEnabled
            self.redactionConfigurationId = redactionConfigurationId
            self.conversationsV1Bridge = conversationsV1Bridge
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Request.Patch.Status {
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

extension TwilioConversationsContracts2.V2.Conversations.Request.Patch {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case closed
        case other(String)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Request.Patch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Configuration: Hashable, Sendable, JSON.Coded {
        @Named("statusCallbacks")
        public var statusCallbacks: [Twilio.Conversations.V2StatusCallbackConfig]?

        public init(statusCallbacks: [Twilio.Conversations.V2StatusCallbackConfig]? = nil) {
            self.statusCallbacks = statusCallbacks
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Reply.Patch.Status {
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

extension TwilioConversationsContracts2.V2.Conversations.Reply.Patch.Configuration.ConversationGroupingType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GROUP_BY_PROFILE": .groupByProfile
            case "GROUP_BY_PARTICIPANT_ADDRESSES": .groupByParticipantAddresses
            case "GROUP_BY_PARTICIPANT_ADDRESSES_AND_CHANNEL_TYPE": .groupByParticipantAddressesAndChannelType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .groupByProfile: "GROUP_BY_PROFILE"
        case .groupByParticipantAddresses: "GROUP_BY_PARTICIPANT_ADDRESSES"
        case .groupByParticipantAddressesAndChannelType: "GROUP_BY_PARTICIPANT_ADDRESSES_AND_CHANNEL_TYPE"
        case .other(let value): value
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Reply.Patch.Configuration {
    public enum ConversationGroupingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case groupByProfile
        case groupByParticipantAddresses
        case groupByParticipantAddressesAndChannelType
        case other(String)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Reply.Patch {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case closed
        case other(String)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Reply.Patch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Configuration: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String?
        public var description: String?
        @Named("conversationGroupingType")
        public var conversationGroupingType: TwilioConversationsContracts2.V2.Conversations.Reply.Patch.Configuration.ConversationGroupingType?
        @Named("memoryStoreId")
        public var memoryStoreId: String?
        @Named("channelSettings")
        public var channelSettings: JSON?
        @Named("statusCallbacks")
        public var statusCallbacks: [Twilio.Conversations.V2StatusCallbackConfig]?
        @Named("intelligenceConfigurationIds")
        public var intelligenceConfigurationIds: [String]?
        @Named("traitExtractionStrategyIds")
        public var traitExtractionStrategyIds: [String]?
        @Named("observationExtractionStrategyIds")
        public var observationExtractionStrategyIds: [String]?
        @Named("memoryExtractionEnabled")
        public var memoryExtractionEnabled: Bool?
        @Named("redactionConfigurationId")
        public var redactionConfigurationId: String?
        @Named("conversationsV1Bridge")
        public var conversationsV1Bridge: Twilio.Conversations.V2ConversationsV1Bridge?

        public init(
            displayName: String? = nil,
            description: String? = nil,
            conversationGroupingType: TwilioConversationsContracts2.V2.Conversations.Reply.Patch.Configuration.ConversationGroupingType? = nil,
            memoryStoreId: String? = nil,
            channelSettings: JSON? = nil,
            statusCallbacks: [Twilio.Conversations.V2StatusCallbackConfig]? = nil,
            intelligenceConfigurationIds: [String]? = nil,
            traitExtractionStrategyIds: [String]? = nil,
            observationExtractionStrategyIds: [String]? = nil,
            memoryExtractionEnabled: Bool? = nil,
            redactionConfigurationId: String? = nil,
            conversationsV1Bridge: Twilio.Conversations.V2ConversationsV1Bridge? = nil
        ) {
            self.displayName = displayName
            self.description = description
            self.conversationGroupingType = conversationGroupingType
            self.memoryStoreId = memoryStoreId
            self.channelSettings = channelSettings
            self.statusCallbacks = statusCallbacks
            self.intelligenceConfigurationIds = intelligenceConfigurationIds
            self.traitExtractionStrategyIds = traitExtractionStrategyIds
            self.observationExtractionStrategyIds = observationExtractionStrategyIds
            self.memoryExtractionEnabled = memoryExtractionEnabled
            self.redactionConfigurationId = redactionConfigurationId
            self.conversationsV1Bridge = conversationsV1Bridge
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Request.DeleteHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioConversationsContracts2.V2.Conversations.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Reply.DeleteHeaders {
    public static var names: [String] { ["Operation-Id", "Retry-After", "Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(operationId: values.operationId, retryAfter: values.retryAfter, location: values.location)
    }

    public var values: Values { .init(operationId: operationId, retryAfter: retryAfter, location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioConversationsContracts2.V2.Conversations.Reply.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Operation-Id")
        public var operationId: String?
        @Named("Retry-After")
        public var retryAfter: Int64?
        @Named("Location")
        public var location: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(operationId: String? = nil, retryAfter: Int64? = nil, location: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.operationId = operationId
            self.retryAfter = retryAfter
            self.location = location
        }
    }
}
