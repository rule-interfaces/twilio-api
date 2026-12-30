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

extension TwilioConversationsContracts2.V2.ControlPlane {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configurations: Configurations.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.ListQuery
            ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.List
            func create(
                _ headers: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.CreateHeaders,
                _ request: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Create
            ) async throws(Twilio.Conversations.Failure)
                -> HTTP.Reply.Message<TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.CreateHeaders, TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.Create>
            func get(id: String) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.Get
            func update(
                id: String,
                _ headers: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.UpdateHeaders,
                _ request: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Update
            ) async throws(Twilio.Conversations.Failure)
                -> HTTP.Reply.Message<TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.UpdateHeaders, TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.Update>
            func patch(
                id: String,
                _ headers: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.PatchHeaders,
                _ request: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Patch
            ) async throws(Twilio.Conversations.Failure)
                -> HTTP.Reply.Message<TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.PatchHeaders, TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.Patch>
            func delete(
                id: String,
                _ headers: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.DeleteHeaders
            ) async throws(Twilio.Conversations.Failure)
                -> HTTP.Reply.Message<TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.DeleteHeaders, TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.Delete>
        }
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations: HTTP.Interface {}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/ControlPlane/Configurations"
        HTTP.Query.form(TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.ListQuery.self)
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/ControlPlane/Configurations"
        HTTP.Header.record(TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.CreateHeaders.self)
        HTTP.Body.json(TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.CreateHeaders>,
                HTTP.Reply.JSON<TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.Create.Codec>
            >,
            Twilio.Conversations.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.Create.coder)
            ),
            or: Twilio.Conversations.Failure.refusal
        )
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/ControlPlane/Configurations"
        \.id
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/ControlPlane/Configurations"
        \.id
        HTTP.Header.record(TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.UpdateHeaders.self)
        HTTP.Body.json(TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.UpdateHeaders>,
                HTTP.Reply.JSON<TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.Update.Codec>
            >,
            Twilio.Conversations.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.UpdateHeaders.self),
                HTTP.Reply.JSON(TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.Update.coder)
            ),
            or: Twilio.Conversations.Failure.refusal
        )
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Patch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v2/ControlPlane/Configurations"
        \.id
        HTTP.Header.record(TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.PatchHeaders.self)
        HTTP.Body.json(TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Patch.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.PatchHeaders>,
                HTTP.Reply.JSON<TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.Patch.Codec>
            >,
            Twilio.Conversations.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.PatchHeaders.self),
                HTTP.Reply.JSON(TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.Patch.coder)
            ),
            or: Twilio.Conversations.Failure.refusal
        )
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/ControlPlane/Configurations"
        \.id
        HTTP.Header.record(TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.DeleteHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.DeleteHeaders>,
                HTTP.Reply.JSON<TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.Delete.Codec>
            >,
            Twilio.Conversations.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.DeleteHeaders.self),
                HTTP.Reply.JSON(TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.Delete.coder)
            ),
            or: Twilio.Conversations.Failure.refusal
        )
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations {
    public enum Request {}
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?
        @Named("memoryStoreId")
        public var memoryStoreId: String?

        public init(pageSize: Int64? = nil, pageToken: String? = nil, memoryStoreId: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.memoryStoreId = memoryStoreId
        }
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String
        public var description: String
        @Named("conversationGroupingType")
        public var conversationGroupingType: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Create.ConversationGroupingType
        @Named("memoryStoreId")
        public var memoryStoreId: String
        @Named("channelSettings")
        public var channelSettings: [String: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Create.ChannelSettings]?
        @Named("statusCallbacks")
        public var statusCallbacks: [TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Create.StatusCallbacks]?
        @Named("intelligenceConfigurationIds")
        public var intelligenceConfigurationIds: [String]?
        @Named("memoryExtractionEnabled")
        public var memoryExtractionEnabled: Bool?
        @Named("redactionConfigurationId")
        public var redactionConfigurationId: String?
        @Named("conversationsV1Bridge")
        public var conversationsV1Bridge: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Create.ConversationsV1Bridge?

        public init(
            displayName: String,
            description: String,
            conversationGroupingType: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Create.ConversationGroupingType,
            memoryStoreId: String,
            channelSettings: [String: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Create.ChannelSettings]? = nil,
            statusCallbacks: [TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Create.StatusCallbacks]? = nil,
            intelligenceConfigurationIds: [String]? = nil,
            memoryExtractionEnabled: Bool? = nil,
            redactionConfigurationId: String? = nil,
            conversationsV1Bridge: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Create.ConversationsV1Bridge? = nil
        ) {
            self.displayName = displayName
            self.description = description
            self.conversationGroupingType = conversationGroupingType
            self.memoryStoreId = memoryStoreId
            self.channelSettings = channelSettings
            self.statusCallbacks = statusCallbacks
            self.intelligenceConfigurationIds = intelligenceConfigurationIds
            self.memoryExtractionEnabled = memoryExtractionEnabled
            self.redactionConfigurationId = redactionConfigurationId
            self.conversationsV1Bridge = conversationsV1Bridge
        }
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String
        @Named("conversationGroupingType")
        public var conversationGroupingType: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Update.ConversationGroupingType
        @Named("memoryStoreId")
        public var memoryStoreId: String
        @Named("channelSettings")
        public var channelSettings: [String: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Update.ChannelSettings]
        @Named("displayName")
        public var displayName: String?
        @Named("statusCallbacks")
        public var statusCallbacks: [TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Update.StatusCallbacks]?
        @Named("intelligenceConfigurationIds")
        public var intelligenceConfigurationIds: [String]?
        @Named("memoryExtractionEnabled")
        public var memoryExtractionEnabled: Bool?
        @Named("redactionConfigurationId")
        public var redactionConfigurationId: String?
        @Named("conversationsV1Bridge")
        public var conversationsV1Bridge: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Update.ConversationsV1Bridge?

        public init(
            description: String,
            conversationGroupingType: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Update.ConversationGroupingType,
            memoryStoreId: String,
            channelSettings: [String: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Update.ChannelSettings],
            displayName: String? = nil,
            statusCallbacks: [TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Update.StatusCallbacks]? = nil,
            intelligenceConfigurationIds: [String]? = nil,
            memoryExtractionEnabled: Bool? = nil,
            redactionConfigurationId: String? = nil,
            conversationsV1Bridge: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Update.ConversationsV1Bridge? = nil
        ) {
            self.description = description
            self.conversationGroupingType = conversationGroupingType
            self.memoryStoreId = memoryStoreId
            self.channelSettings = channelSettings
            self.displayName = displayName
            self.statusCallbacks = statusCallbacks
            self.intelligenceConfigurationIds = intelligenceConfigurationIds
            self.memoryExtractionEnabled = memoryExtractionEnabled
            self.redactionConfigurationId = redactionConfigurationId
            self.conversationsV1Bridge = conversationsV1Bridge
        }
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request {
    public struct PatchHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Patch: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String?
        public var description: String?
        @Named("conversationGroupingType")
        public var conversationGroupingType: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Patch.ConversationGroupingType?
        @Named("memoryStoreId")
        public var memoryStoreId: String?
        @Named("channelSettings")
        public var channelSettings: [String: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Patch.ChannelSettings]?
        @Named("statusCallbacks")
        public var statusCallbacks: [TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Patch.StatusCallbacks]?
        @Named("intelligenceConfigurationIds")
        public var intelligenceConfigurationIds: [String]?
        @Named("memoryExtractionEnabled")
        public var memoryExtractionEnabled: Bool?
        @Named("redactionConfigurationId")
        public var redactionConfigurationId: String?
        @Named("conversationsV1Bridge")
        public var conversationsV1Bridge: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Patch.ConversationsV1Bridge?

        public init(
            displayName: String? = nil,
            description: String? = nil,
            conversationGroupingType: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Patch.ConversationGroupingType? = nil,
            memoryStoreId: String? = nil,
            channelSettings: [String: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Patch.ChannelSettings]? = nil,
            statusCallbacks: [TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Patch.StatusCallbacks]? = nil,
            intelligenceConfigurationIds: [String]? = nil,
            memoryExtractionEnabled: Bool? = nil,
            redactionConfigurationId: String? = nil,
            conversationsV1Bridge: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Patch.ConversationsV1Bridge? = nil
        ) {
            self.displayName = displayName
            self.description = description
            self.conversationGroupingType = conversationGroupingType
            self.memoryStoreId = memoryStoreId
            self.channelSettings = channelSettings
            self.statusCallbacks = statusCallbacks
            self.intelligenceConfigurationIds = intelligenceConfigurationIds
            self.memoryExtractionEnabled = memoryExtractionEnabled
            self.redactionConfigurationId = redactionConfigurationId
            self.conversationsV1Bridge = conversationsV1Bridge
        }
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations {
    public enum Reply {}
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var configurations: [TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.List.Configurations]
        public var meta: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.List.Meta

        public init(
            configurations: [TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.List.Configurations],
            meta: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.List.Meta
        ) {
            self.configurations = configurations
            self.meta = meta
        }
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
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

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("displayName")
        public var displayName: String
        public var description: String
        @Named("conversationGroupingType")
        public var conversationGroupingType: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.Get.ConversationGroupingType
        @Named("memoryStoreId")
        public var memoryStoreId: String
        @Named("channelSettings")
        public var channelSettings: [String: Twilio.Conversations.V2ChannelSetting]?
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
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var version: Int64?

        public init(
            id: String,
            displayName: String,
            description: String,
            conversationGroupingType: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.Get.ConversationGroupingType,
            memoryStoreId: String,
            channelSettings: [String: Twilio.Conversations.V2ChannelSetting]? = nil,
            statusCallbacks: [Twilio.Conversations.V2StatusCallbackConfig]? = nil,
            intelligenceConfigurationIds: [String]? = nil,
            traitExtractionStrategyIds: [String]? = nil,
            observationExtractionStrategyIds: [String]? = nil,
            memoryExtractionEnabled: Bool? = nil,
            redactionConfigurationId: String? = nil,
            conversationsV1Bridge: Twilio.Conversations.V2ConversationsV1Bridge? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            version: Int64? = nil
        ) {
            self.id = id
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
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.version = version
        }
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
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

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply {
    public struct PatchHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Patch: Hashable, Sendable, JSON.Coded {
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

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply {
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

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply {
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

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.List.Configurations.ConversationGroupingType {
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

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.List.Configurations {
    public enum ConversationGroupingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case groupByProfile
        case groupByParticipantAddresses
        case groupByParticipantAddressesAndChannelType
        case other(String)
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Configurations: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("displayName")
        public var displayName: String
        public var description: String
        @Named("conversationGroupingType")
        public var conversationGroupingType: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.List.Configurations.ConversationGroupingType
        @Named("memoryStoreId")
        public var memoryStoreId: String
        @Named("channelSettings")
        public var channelSettings: [String: Twilio.Conversations.V2ChannelSetting]?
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
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var version: Int64?

        public init(
            id: String,
            displayName: String,
            description: String,
            conversationGroupingType: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.List.Configurations.ConversationGroupingType,
            memoryStoreId: String,
            channelSettings: [String: Twilio.Conversations.V2ChannelSetting]? = nil,
            statusCallbacks: [Twilio.Conversations.V2StatusCallbackConfig]? = nil,
            intelligenceConfigurationIds: [String]? = nil,
            traitExtractionStrategyIds: [String]? = nil,
            observationExtractionStrategyIds: [String]? = nil,
            memoryExtractionEnabled: Bool? = nil,
            redactionConfigurationId: String? = nil,
            conversationsV1Bridge: Twilio.Conversations.V2ConversationsV1Bridge? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            version: Int64? = nil
        ) {
            self.id = id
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
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.version = version
        }
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.List {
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

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Create.ConversationGroupingType {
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

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Create.ChannelSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusTimeouts: Hashable, Sendable, JSON.Coded {
        public var inactive: Int64?
        public var closed: Int64?

        public init(inactive: Int64? = nil, closed: Int64? = nil) {
            self.inactive = inactive
            self.closed = closed
        }
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Create.ChannelSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaptureRules: Hashable, Sendable, JSON.Coded {
        public var from: String
        public var to: String
        public var metadata: [String: String]?

        public init(from: String, to: String, metadata: [String: String]? = nil) {
            self.from = from
            self.to = to
            self.metadata = metadata
        }
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Create.StatusCallbacks.Method {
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

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Create.StatusCallbacks {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case post
        case get
        case other(String)
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Create {
    public enum ConversationGroupingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case groupByProfile
        case groupByParticipantAddresses
        case groupByParticipantAddressesAndChannelType
        case other(String)
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelSettings: Hashable, Sendable, JSON.Coded {
        @Named("statusTimeouts")
        public var statusTimeouts: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Create.ChannelSettings.StatusTimeouts?
        @Named("captureRules")
        public var captureRules: [TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Create.ChannelSettings.CaptureRules]?

        public init(
            statusTimeouts: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Create.ChannelSettings.StatusTimeouts? = nil,
            captureRules: [TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Create.ChannelSettings.CaptureRules]? = nil
        ) {
            self.statusTimeouts = statusTimeouts
            self.captureRules = captureRules
        }
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusCallbacks: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var method: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Create.StatusCallbacks.Method?

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, method: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Create.StatusCallbacks.Method? = nil) {
            self.url = url
            self.method = method
        }
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationsV1Bridge: Hashable, Sendable, JSON.Coded {
        @Named("serviceId")
        public var serviceId: String

        public init(serviceId: String) {
            self.serviceId = serviceId
        }
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.CreateHeaders {
    public static var names: [String] { ["Operation-Id", "Retry-After", "Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(operationId: values.operationId, retryAfter: values.retryAfter, location: values.location)
    }

    public var values: Values { .init(operationId: operationId, retryAfter: retryAfter, location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.CreateHeaders {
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

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.Get.ConversationGroupingType {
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

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.Get {
    public enum ConversationGroupingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case groupByProfile
        case groupByParticipantAddresses
        case groupByParticipantAddressesAndChannelType
        case other(String)
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Update.ConversationGroupingType {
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

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Update.ChannelSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusTimeouts: Hashable, Sendable, JSON.Coded {
        public var inactive: Int64?
        public var closed: Int64?

        public init(inactive: Int64? = nil, closed: Int64? = nil) {
            self.inactive = inactive
            self.closed = closed
        }
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Update.ChannelSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaptureRules: Hashable, Sendable, JSON.Coded {
        public var from: String
        public var to: String
        public var metadata: [String: String]?

        public init(from: String, to: String, metadata: [String: String]? = nil) {
            self.from = from
            self.to = to
            self.metadata = metadata
        }
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Update.StatusCallbacks.Method {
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

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Update.StatusCallbacks {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case post
        case get
        case other(String)
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Update {
    public enum ConversationGroupingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case groupByProfile
        case groupByParticipantAddresses
        case groupByParticipantAddressesAndChannelType
        case other(String)
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelSettings: Hashable, Sendable, JSON.Coded {
        @Named("statusTimeouts")
        public var statusTimeouts: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Update.ChannelSettings.StatusTimeouts?
        @Named("captureRules")
        public var captureRules: [TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Update.ChannelSettings.CaptureRules]?

        public init(
            statusTimeouts: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Update.ChannelSettings.StatusTimeouts? = nil,
            captureRules: [TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Update.ChannelSettings.CaptureRules]? = nil
        ) {
            self.statusTimeouts = statusTimeouts
            self.captureRules = captureRules
        }
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusCallbacks: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var method: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Update.StatusCallbacks.Method?

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, method: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Update.StatusCallbacks.Method? = nil) {
            self.url = url
            self.method = method
        }
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationsV1Bridge: Hashable, Sendable, JSON.Coded {
        @Named("serviceId")
        public var serviceId: String

        public init(serviceId: String) {
            self.serviceId = serviceId
        }
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.UpdateHeaders {
    public static var names: [String] { ["Operation-Id", "Retry-After", "Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(operationId: values.operationId, retryAfter: values.retryAfter, location: values.location)
    }

    public var values: Values { .init(operationId: operationId, retryAfter: retryAfter, location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.UpdateHeaders {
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

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.PatchHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.PatchHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Patch.ConversationGroupingType {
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

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Patch.ChannelSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusTimeouts: Hashable, Sendable, JSON.Coded {
        public var inactive: Int64?
        public var closed: Int64?

        public init(inactive: Int64? = nil, closed: Int64? = nil) {
            self.inactive = inactive
            self.closed = closed
        }
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Patch.ChannelSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaptureRules: Hashable, Sendable, JSON.Coded {
        public var from: String
        public var to: String
        public var metadata: [String: String]?

        public init(from: String, to: String, metadata: [String: String]? = nil) {
            self.from = from
            self.to = to
            self.metadata = metadata
        }
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Patch.StatusCallbacks.Method {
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

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Patch.StatusCallbacks {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case post
        case get
        case other(String)
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Patch {
    public enum ConversationGroupingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case groupByProfile
        case groupByParticipantAddresses
        case groupByParticipantAddressesAndChannelType
        case other(String)
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Patch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelSettings: Hashable, Sendable, JSON.Coded {
        @Named("statusTimeouts")
        public var statusTimeouts: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Patch.ChannelSettings.StatusTimeouts?
        @Named("captureRules")
        public var captureRules: [TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Patch.ChannelSettings.CaptureRules]?

        public init(
            statusTimeouts: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Patch.ChannelSettings.StatusTimeouts? = nil,
            captureRules: [TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Patch.ChannelSettings.CaptureRules]? = nil
        ) {
            self.statusTimeouts = statusTimeouts
            self.captureRules = captureRules
        }
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Patch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusCallbacks: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var method: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Patch.StatusCallbacks.Method?

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, method: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Patch.StatusCallbacks.Method? = nil) {
            self.url = url
            self.method = method
        }
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Patch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationsV1Bridge: Hashable, Sendable, JSON.Coded {
        @Named("serviceId")
        public var serviceId: String

        public init(serviceId: String) {
            self.serviceId = serviceId
        }
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.PatchHeaders {
    public static var names: [String] { ["Operation-Id", "Retry-After", "Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(operationId: values.operationId, retryAfter: values.retryAfter, location: values.location)
    }

    public var values: Values { .init(operationId: operationId, retryAfter: retryAfter, location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.PatchHeaders {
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

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.DeleteHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.DeleteHeaders {
    public static var names: [String] { ["Operation-Id", "Retry-After", "Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(operationId: values.operationId, retryAfter: values.retryAfter, location: values.location)
    }

    public var values: Values { .init(operationId: operationId, retryAfter: retryAfter, location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.DeleteHeaders {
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
