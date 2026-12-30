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

extension TwilioConversationsContracts1.V1.Configuration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Addresses: Addresses.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: TwilioConversationsContracts1.V1.Configuration.Addresses.Request.ListQuery
            ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts1.V1.Configuration.Addresses.Reply.List
            func create(_ request: TwilioConversationsContracts1.V1.Configuration.Addresses.Request.Create) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ConfigurationAddress
            func get(sid: String) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ConfigurationAddress
            func update(
                sid: String,
                _ request: TwilioConversationsContracts1.V1.Configuration.Addresses.Request.Update
            ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ConfigurationAddress
            func delete(sid: String) async throws(Twilio.Conversations.Failure)
        }
    }
}

extension TwilioConversationsContracts1.V1.Configuration.Addresses: HTTP.Interface {}

extension TwilioConversationsContracts1.V1.Configuration.Addresses.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Configuration/Addresses"
        HTTP.Query.form(TwilioConversationsContracts1.V1.Configuration.Addresses.Request.ListQuery.self)
    }
}

extension TwilioConversationsContracts1.V1.Configuration.Addresses.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Configuration/Addresses"
        HTTP.Body.form(TwilioConversationsContracts1.V1.Configuration.Addresses.Request.Create.self)
    }
}

extension TwilioConversationsContracts1.V1.Configuration.Addresses.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Configuration/Addresses"
        \.sid
    }
}

extension TwilioConversationsContracts1.V1.Configuration.Addresses.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Configuration/Addresses"
        \.sid
        HTTP.Body.form(TwilioConversationsContracts1.V1.Configuration.Addresses.Request.Update.self)
    }
}

extension TwilioConversationsContracts1.V1.Configuration.Addresses.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Configuration/Addresses"
        \.sid
    }
}

extension TwilioConversationsContracts1.V1.Configuration.Addresses {
    public enum Request {}
}

extension TwilioConversationsContracts1.V1.Configuration.Addresses.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Type")
        public var type: String?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(type: String? = nil, pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.type = type
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioConversationsContracts1.V1.Configuration.Addresses.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("Type")
        public var type: TwilioConversationsContracts1.V1.Configuration.Addresses.Request.Create.TypeValue
        @Named("Address")
        public var address: String
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("AutoCreation.Enabled")
        public var autoCreationEnabled: Bool?
        @Named("AutoCreation.Type")
        public var autoCreationType: TwilioConversationsContracts1.V1.Configuration.Addresses.Request.Create.AutoCreationType?
        @Named("AutoCreation.ConversationServiceSid")
        public var autoCreationConversationServiceSid: String?
        @Named("AutoCreation.WebhookUrl")
        public var autoCreationWebhookUrl: String?
        @Named("AutoCreation.WebhookMethod")
        public var autoCreationWebhookMethod: TwilioConversationsContracts1.V1.Configuration.Addresses.Request.Create.AutoCreationWebhookMethod?
        @Named("AutoCreation.WebhookFilters")
        public var autoCreationWebhookFilters: [String]?
        @Named("AutoCreation.StudioFlowSid")
        public var autoCreationStudioFlowSid: String?
        @Named("AutoCreation.StudioRetryCount")
        public var autoCreationStudioRetryCount: Int64?
        @Named("AddressCountry")
        public var addressCountry: String?

        public init(
            type: TwilioConversationsContracts1.V1.Configuration.Addresses.Request.Create.TypeValue,
            address: String,
            friendlyName: String? = nil,
            autoCreationEnabled: Bool? = nil,
            autoCreationType: TwilioConversationsContracts1.V1.Configuration.Addresses.Request.Create.AutoCreationType? = nil,
            autoCreationConversationServiceSid: String? = nil,
            autoCreationWebhookUrl: String? = nil,
            autoCreationWebhookMethod: TwilioConversationsContracts1.V1.Configuration.Addresses.Request.Create.AutoCreationWebhookMethod? = nil,
            autoCreationWebhookFilters: [String]? = nil,
            autoCreationStudioFlowSid: String? = nil,
            autoCreationStudioRetryCount: Int64? = nil,
            addressCountry: String? = nil
        ) {
            self.type = type
            self.address = address
            self.friendlyName = friendlyName
            self.autoCreationEnabled = autoCreationEnabled
            self.autoCreationType = autoCreationType
            self.autoCreationConversationServiceSid = autoCreationConversationServiceSid
            self.autoCreationWebhookUrl = autoCreationWebhookUrl
            self.autoCreationWebhookMethod = autoCreationWebhookMethod
            self.autoCreationWebhookFilters = autoCreationWebhookFilters
            self.autoCreationStudioFlowSid = autoCreationStudioFlowSid
            self.autoCreationStudioRetryCount = autoCreationStudioRetryCount
            self.addressCountry = addressCountry
        }
    }
}

extension TwilioConversationsContracts1.V1.Configuration.Addresses.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("AutoCreation.Enabled")
        public var autoCreationEnabled: Bool?
        @Named("AutoCreation.Type")
        public var autoCreationType: TwilioConversationsContracts1.V1.Configuration.Addresses.Request.Update.AutoCreationType?
        @Named("AutoCreation.ConversationServiceSid")
        public var autoCreationConversationServiceSid: String?
        @Named("AutoCreation.WebhookUrl")
        public var autoCreationWebhookUrl: String?
        @Named("AutoCreation.WebhookMethod")
        public var autoCreationWebhookMethod: TwilioConversationsContracts1.V1.Configuration.Addresses.Request.Update.AutoCreationWebhookMethod?
        @Named("AutoCreation.WebhookFilters")
        public var autoCreationWebhookFilters: [String]?
        @Named("AutoCreation.StudioFlowSid")
        public var autoCreationStudioFlowSid: String?
        @Named("AutoCreation.StudioRetryCount")
        public var autoCreationStudioRetryCount: Int64?

        public init(
            friendlyName: String? = nil,
            autoCreationEnabled: Bool? = nil,
            autoCreationType: TwilioConversationsContracts1.V1.Configuration.Addresses.Request.Update.AutoCreationType? = nil,
            autoCreationConversationServiceSid: String? = nil,
            autoCreationWebhookUrl: String? = nil,
            autoCreationWebhookMethod: TwilioConversationsContracts1.V1.Configuration.Addresses.Request.Update.AutoCreationWebhookMethod? = nil,
            autoCreationWebhookFilters: [String]? = nil,
            autoCreationStudioFlowSid: String? = nil,
            autoCreationStudioRetryCount: Int64? = nil
        ) {
            self.friendlyName = friendlyName
            self.autoCreationEnabled = autoCreationEnabled
            self.autoCreationType = autoCreationType
            self.autoCreationConversationServiceSid = autoCreationConversationServiceSid
            self.autoCreationWebhookUrl = autoCreationWebhookUrl
            self.autoCreationWebhookMethod = autoCreationWebhookMethod
            self.autoCreationWebhookFilters = autoCreationWebhookFilters
            self.autoCreationStudioFlowSid = autoCreationStudioFlowSid
            self.autoCreationStudioRetryCount = autoCreationStudioRetryCount
        }
    }
}

extension TwilioConversationsContracts1.V1.Configuration.Addresses {
    public enum Reply {}
}

extension TwilioConversationsContracts1.V1.Configuration.Addresses.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var addressConfigurations: [Twilio.Conversations.V1ConfigurationAddress]?
        public var meta: TwilioConversationsContracts1.V1.Configuration.Addresses.Reply.List.Meta?

        public init(addressConfigurations: [Twilio.Conversations.V1ConfigurationAddress]? = nil, meta: TwilioConversationsContracts1.V1.Configuration.Addresses.Reply.List.Meta? = nil) {
            self.addressConfigurations = addressConfigurations
            self.meta = meta
        }
    }
}

extension TwilioConversationsContracts1.V1.Configuration.Addresses.Reply.List {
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

extension TwilioConversationsContracts1.V1.Configuration.Addresses.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension TwilioConversationsContracts1.V1.Configuration.Addresses.Request.Create.AutoCreationType {
    public var description: String { rawValue }
}

extension TwilioConversationsContracts1.V1.Configuration.Addresses.Request.Create.AutoCreationWebhookMethod {
    public var description: String { rawValue }
}

extension TwilioConversationsContracts1.V1.Configuration.Addresses.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case sms
        case whatsapp
        case messenger
        case gbm
        case email
        case rcs
        case apple
        case chat
    }
}

extension TwilioConversationsContracts1.V1.Configuration.Addresses.Request.Create {
    public enum AutoCreationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case webhook
        case studio
        case `default`
    }
}

extension TwilioConversationsContracts1.V1.Configuration.Addresses.Request.Create {
    public enum AutoCreationWebhookMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get
        case post
    }
}

extension TwilioConversationsContracts1.V1.Configuration.Addresses.Request.Update.AutoCreationType {
    public var description: String { rawValue }
}

extension TwilioConversationsContracts1.V1.Configuration.Addresses.Request.Update.AutoCreationWebhookMethod {
    public var description: String { rawValue }
}

extension TwilioConversationsContracts1.V1.Configuration.Addresses.Request.Update {
    public enum AutoCreationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case webhook
        case studio
        case `default`
    }
}

extension TwilioConversationsContracts1.V1.Configuration.Addresses.Request.Update {
    public enum AutoCreationWebhookMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get
        case post
    }
}
