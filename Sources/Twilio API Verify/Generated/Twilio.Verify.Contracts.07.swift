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
public import Twilio_API_Verify_Types

extension TwilioVerifyContracts.API.V2.Services {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MessagingConfigurations: MessagingConfigurations.Interface, Sendable {
        public protocol Interface {
            func list(
                serviceSid: String,
                _ query: TwilioVerifyContracts.API.V2.Services.MessagingConfigurations.Request.ListQuery
            ) async throws(Twilio.Verify.Failure) -> TwilioVerifyContracts.API.V2.Services.MessagingConfigurations.Reply.List
            func create(
                serviceSid: String,
                _ request: TwilioVerifyContracts.API.V2.Services.MessagingConfigurations.Request.Create
            ) async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceMessagingConfiguration
            func get(serviceSid: String, country: String) async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceMessagingConfiguration
            func update(
                serviceSid: String,
                country: String,
                _ request: TwilioVerifyContracts.API.V2.Services.MessagingConfigurations.Request.Update
            ) async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceMessagingConfiguration
            func delete(serviceSid: String, country: String) async throws(Twilio.Verify.Failure)
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.MessagingConfigurations: HTTP.Interface {}

extension TwilioVerifyContracts.API.V2.Services.MessagingConfigurations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Services"
        \.serviceSid
        "MessagingConfigurations"
        HTTP.Query.form(TwilioVerifyContracts.API.V2.Services.MessagingConfigurations.Request.ListQuery.self)
    }
}

extension TwilioVerifyContracts.API.V2.Services.MessagingConfigurations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Services"
        \.serviceSid
        "MessagingConfigurations"
        HTTP.Body.form(TwilioVerifyContracts.API.V2.Services.MessagingConfigurations.Request.Create.self)
    }
}

extension TwilioVerifyContracts.API.V2.Services.MessagingConfigurations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Services"
        \.serviceSid
        "MessagingConfigurations"
        \.country
    }
}

extension TwilioVerifyContracts.API.V2.Services.MessagingConfigurations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Services"
        \.serviceSid
        "MessagingConfigurations"
        \.country
        HTTP.Body.form(TwilioVerifyContracts.API.V2.Services.MessagingConfigurations.Request.Update.self)
    }
}

extension TwilioVerifyContracts.API.V2.Services.MessagingConfigurations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/Services"
        \.serviceSid
        "MessagingConfigurations"
        \.country
    }
}

extension TwilioVerifyContracts.API.V2.Services.MessagingConfigurations {
    public enum Request {}
}

extension TwilioVerifyContracts.API.V2.Services.MessagingConfigurations.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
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

extension TwilioVerifyContracts.API.V2.Services.MessagingConfigurations.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form::Form.Coded {
        @Named("Country")
        public var country: String
        @Named("MessagingServiceSid")
        public var messagingServiceSid: String

        public init(country: String, messagingServiceSid: String) {
            self.country = country
            self.messagingServiceSid = messagingServiceSid
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.MessagingConfigurations.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form::Form.Coded {
        @Named("MessagingServiceSid")
        public var messagingServiceSid: String

        public init(messagingServiceSid: String) {
            self.messagingServiceSid = messagingServiceSid
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.MessagingConfigurations {
    public enum Reply {}
}

extension TwilioVerifyContracts.API.V2.Services.MessagingConfigurations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var messagingConfigurations: [Twilio.Verify.ServiceMessagingConfiguration]?
        public var meta: TwilioVerifyContracts.API.V2.Services.MessagingConfigurations.Reply.List.Meta?

        public init(messagingConfigurations: [Twilio.Verify.ServiceMessagingConfiguration]? = nil, meta: TwilioVerifyContracts.API.V2.Services.MessagingConfigurations.Reply.List.Meta? = nil) {
            self.messagingConfigurations = messagingConfigurations
            self.meta = meta
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.MessagingConfigurations.Reply.List {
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
