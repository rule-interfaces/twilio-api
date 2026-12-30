public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_API_Conversations_Types

extension TwilioConversationsContracts1.V1.Services.Conversations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            func list(
                chatServiceSid: String,
                conversationSid: String,
                _ query: TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Request.ListQuery
            ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Reply.List
            func create(
                chatServiceSid: String,
                conversationSid: String,
                _ request: TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Request.Create
            ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceConversationScopedWebhook
            func get(chatServiceSid: String, conversationSid: String, sid: String) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceConversationScopedWebhook
            func update(
                chatServiceSid: String,
                conversationSid: String,
                sid: String,
                _ request: TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Request.Update
            ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceConversationScopedWebhook
            func delete(chatServiceSid: String, conversationSid: String, sid: String) async throws(Twilio.Conversations.Failure)
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Webhooks: HTTP.Interface {}

extension TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.chatServiceSid
        "Conversations"
        \.conversationSid
        "Webhooks"
        HTTP.Query.form(TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Request.ListQuery.self)
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.chatServiceSid
        "Conversations"
        \.conversationSid
        "Webhooks"
        HTTP.Body.form(TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Request.Create.self)
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.chatServiceSid
        "Conversations"
        \.conversationSid
        "Webhooks"
        \.sid
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.chatServiceSid
        "Conversations"
        \.conversationSid
        "Webhooks"
        \.sid
        HTTP.Body.form(TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Request.Update.self)
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Services"
        \.chatServiceSid
        "Conversations"
        \.conversationSid
        "Webhooks"
        \.sid
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Webhooks {
    public enum Request {}
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("Target")
        public var target: TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Request.Create.Target
        @Named("Configuration.Url")
        public var configurationUrl: String?
        @Named("Configuration.Method")
        public var configurationMethod: TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Request.Create.ConfigurationMethod?
        @Named("Configuration.Filters")
        public var configurationFilters: [String]?
        @Named("Configuration.Triggers")
        public var configurationTriggers: [String]?
        @Named("Configuration.FlowSid")
        public var configurationFlowSid: String?
        @Named("Configuration.ReplayAfter")
        public var configurationReplayAfter: Int64?

        public init(
            target: TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Request.Create.Target,
            configurationUrl: String? = nil,
            configurationMethod: TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Request.Create.ConfigurationMethod? = nil,
            configurationFilters: [String]? = nil,
            configurationTriggers: [String]? = nil,
            configurationFlowSid: String? = nil,
            configurationReplayAfter: Int64? = nil
        ) {
            self.target = target
            self.configurationUrl = configurationUrl
            self.configurationMethod = configurationMethod
            self.configurationFilters = configurationFilters
            self.configurationTriggers = configurationTriggers
            self.configurationFlowSid = configurationFlowSid
            self.configurationReplayAfter = configurationReplayAfter
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Configuration.Url")
        public var configurationUrl: String?
        @Named("Configuration.Method")
        public var configurationMethod: TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Request.Update.ConfigurationMethod?
        @Named("Configuration.Filters")
        public var configurationFilters: [String]?
        @Named("Configuration.Triggers")
        public var configurationTriggers: [String]?
        @Named("Configuration.FlowSid")
        public var configurationFlowSid: String?

        public init(
            configurationUrl: String? = nil,
            configurationMethod: TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Request.Update.ConfigurationMethod? = nil,
            configurationFilters: [String]? = nil,
            configurationTriggers: [String]? = nil,
            configurationFlowSid: String? = nil
        ) {
            self.configurationUrl = configurationUrl
            self.configurationMethod = configurationMethod
            self.configurationFilters = configurationFilters
            self.configurationTriggers = configurationTriggers
            self.configurationFlowSid = configurationFlowSid
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Webhooks {
    public enum Reply {}
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var webhooks: [Twilio.Conversations.V1ServiceConversationScopedWebhook]?
        public var meta: TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Reply.List.Meta?

        public init(webhooks: [Twilio.Conversations.V1ServiceConversationScopedWebhook]? = nil, meta: TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Reply.List.Meta? = nil) {
            self.webhooks = webhooks
            self.meta = meta
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var firstPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var key: String?
        public var nextPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var page: Int64?
        public var pageSize: Int64?
        public var previousPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            firstPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            key: String? = nil,
            nextPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            previousPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.firstPageUrl = firstPageUrl
            self.key = key
            self.nextPageUrl = nextPageUrl
            self.page = page
            self.pageSize = pageSize
            self.previousPageUrl = previousPageUrl
            self.url = url
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Request.Create.Target {
    public var description: String { rawValue }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Request.Create.ConfigurationMethod {
    public var description: String { rawValue }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Request.Create {
    public enum Target: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case webhook
        case trigger
        case studio
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Request.Create {
    public enum ConfigurationMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get
        case post
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Request.Update.ConfigurationMethod {
    public var description: String { rawValue }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Request.Update {
    public enum ConfigurationMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get
        case post
    }
}
