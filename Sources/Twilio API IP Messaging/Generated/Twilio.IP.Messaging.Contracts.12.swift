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
public import Twilio_API_IP_Messaging_Types

extension TwilioIPMessagingContracts.API.V2.Services.Channels {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            func list(
                serviceSid: String,
                channelSid: String,
                _ query: TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Request.ListQuery
            ) async throws(Twilio.IP.Messaging.Failure) -> TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Reply.List
            func create(
                serviceSid: String,
                channelSid: String,
                _ request: TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Request.Create
            ) async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V2ServiceChannelWebhook
            func get(serviceSid: String, channelSid: String, sid: String) async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V2ServiceChannelWebhook
            func update(
                serviceSid: String,
                channelSid: String,
                sid: String,
                _ request: TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Request.Update
            ) async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V2ServiceChannelWebhook
            func delete(serviceSid: String, channelSid: String, sid: String) async throws(Twilio.IP.Messaging.Failure)
        }
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks: HTTP.Interface {}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Services"
        \.serviceSid
        "Channels"
        \.channelSid
        "Webhooks"
        HTTP.Query.form(TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Request.ListQuery.self)
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Services"
        \.serviceSid
        "Channels"
        \.channelSid
        "Webhooks"
        HTTP.Body.form(TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Request.Create.self)
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Services"
        \.serviceSid
        "Channels"
        \.channelSid
        "Webhooks"
        \.sid
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Services"
        \.serviceSid
        "Channels"
        \.channelSid
        "Webhooks"
        \.sid
        HTTP.Body.form(TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Request.Update.self)
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/Services"
        \.serviceSid
        "Channels"
        \.channelSid
        "Webhooks"
        \.sid
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks {
    public enum Request {}
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Request {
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

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("Type")
        public var type: TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Request.Create.TypeValue
        @Named("Configuration.Url")
        public var configurationUrl: String?
        @Named("Configuration.Method")
        public var configurationMethod: TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Request.Create.ConfigurationMethod?
        @Named("Configuration.Filters")
        public var configurationFilters: [String]?
        @Named("Configuration.Triggers")
        public var configurationTriggers: [String]?
        @Named("Configuration.FlowSid")
        public var configurationFlowSid: String?
        @Named("Configuration.RetryCount")
        public var configurationRetryCount: Int64?

        public init(
            type: TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Request.Create.TypeValue,
            configurationUrl: String? = nil,
            configurationMethod: TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Request.Create.ConfigurationMethod? = nil,
            configurationFilters: [String]? = nil,
            configurationTriggers: [String]? = nil,
            configurationFlowSid: String? = nil,
            configurationRetryCount: Int64? = nil
        ) {
            self.type = type
            self.configurationUrl = configurationUrl
            self.configurationMethod = configurationMethod
            self.configurationFilters = configurationFilters
            self.configurationTriggers = configurationTriggers
            self.configurationFlowSid = configurationFlowSid
            self.configurationRetryCount = configurationRetryCount
        }
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Configuration.Url")
        public var configurationUrl: String?
        @Named("Configuration.Method")
        public var configurationMethod: TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Request.Update.ConfigurationMethod?
        @Named("Configuration.Filters")
        public var configurationFilters: [String]?
        @Named("Configuration.Triggers")
        public var configurationTriggers: [String]?
        @Named("Configuration.FlowSid")
        public var configurationFlowSid: String?
        @Named("Configuration.RetryCount")
        public var configurationRetryCount: Int64?

        public init(
            configurationUrl: String? = nil,
            configurationMethod: TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Request.Update.ConfigurationMethod? = nil,
            configurationFilters: [String]? = nil,
            configurationTriggers: [String]? = nil,
            configurationFlowSid: String? = nil,
            configurationRetryCount: Int64? = nil
        ) {
            self.configurationUrl = configurationUrl
            self.configurationMethod = configurationMethod
            self.configurationFilters = configurationFilters
            self.configurationTriggers = configurationTriggers
            self.configurationFlowSid = configurationFlowSid
            self.configurationRetryCount = configurationRetryCount
        }
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks {
    public enum Reply {}
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var webhooks: [Twilio.IP.Messaging.V2ServiceChannelWebhook]?
        public var meta: TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Reply.List.Meta?

        public init(webhooks: [Twilio.IP.Messaging.V2ServiceChannelWebhook]? = nil, meta: TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Reply.List.Meta? = nil) {
            self.webhooks = webhooks
            self.meta = meta
        }
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Reply.List {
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

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Request.Create.ConfigurationMethod {
    public var description: String { rawValue }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case webhook
        case trigger
        case studio
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Request.Create {
    public enum ConfigurationMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Request.Update.ConfigurationMethod {
    public var description: String { rawValue }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Request.Update {
    public enum ConfigurationMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}
