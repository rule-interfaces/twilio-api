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
public import Twilio_API_Serverless_Types

extension TwilioServerlessContracts.API.V1.Services.Environments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Variables: Variables.Interface, Sendable {
        public protocol Interface {
            func list(
                serviceSid: String,
                environmentSid: String,
                _ query: TwilioServerlessContracts.API.V1.Services.Environments.Variables.Request.ListQuery
            ) async throws(Twilio.Serverless.Failure) -> TwilioServerlessContracts.API.V1.Services.Environments.Variables.Reply.List
            func create(
                serviceSid: String,
                environmentSid: String,
                _ request: TwilioServerlessContracts.API.V1.Services.Environments.Variables.Request.Create
            ) async throws(Twilio.Serverless.Failure) -> Twilio.Serverless.ServiceEnvironmentVariable
            func get(serviceSid: String, environmentSid: String, sid: String) async throws(Twilio.Serverless.Failure) -> Twilio.Serverless.ServiceEnvironmentVariable
            func update(
                serviceSid: String,
                environmentSid: String,
                sid: String,
                _ request: TwilioServerlessContracts.API.V1.Services.Environments.Variables.Request.Update
            ) async throws(Twilio.Serverless.Failure) -> Twilio.Serverless.ServiceEnvironmentVariable
            func delete(serviceSid: String, environmentSid: String, sid: String) async throws(Twilio.Serverless.Failure)
        }
    }
}

extension TwilioServerlessContracts.API.V1.Services.Environments.Variables: HTTP.Interface {}

extension TwilioServerlessContracts.API.V1.Services.Environments.Variables.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "Environments"
        \.environmentSid
        "Variables"
        HTTP.Query.form(TwilioServerlessContracts.API.V1.Services.Environments.Variables.Request.ListQuery.self)
    }
}

extension TwilioServerlessContracts.API.V1.Services.Environments.Variables.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.serviceSid
        "Environments"
        \.environmentSid
        "Variables"
        HTTP.Body.form(TwilioServerlessContracts.API.V1.Services.Environments.Variables.Request.Create.self)
    }
}

extension TwilioServerlessContracts.API.V1.Services.Environments.Variables.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "Environments"
        \.environmentSid
        "Variables"
        \.sid
    }
}

extension TwilioServerlessContracts.API.V1.Services.Environments.Variables.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.serviceSid
        "Environments"
        \.environmentSid
        "Variables"
        \.sid
        HTTP.Body.form(TwilioServerlessContracts.API.V1.Services.Environments.Variables.Request.Update.self)
    }
}

extension TwilioServerlessContracts.API.V1.Services.Environments.Variables.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Services"
        \.serviceSid
        "Environments"
        \.environmentSid
        "Variables"
        \.sid
    }
}

extension TwilioServerlessContracts.API.V1.Services.Environments.Variables {
    public enum Request {}
}

extension TwilioServerlessContracts.API.V1.Services.Environments.Variables.Request {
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

extension TwilioServerlessContracts.API.V1.Services.Environments.Variables.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("Key")
        public var key: String
        @Named("Value")
        public var value: String

        public init(key: String, value: String) {
            self.key = key
            self.value = value
        }
    }
}

extension TwilioServerlessContracts.API.V1.Services.Environments.Variables.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Key")
        public var key: String?
        @Named("Value")
        public var value: String?

        public init(key: String? = nil, value: String? = nil) {
            self.key = key
            self.value = value
        }
    }
}

extension TwilioServerlessContracts.API.V1.Services.Environments.Variables {
    public enum Reply {}
}

extension TwilioServerlessContracts.API.V1.Services.Environments.Variables.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var variables: [Twilio.Serverless.ServiceEnvironmentVariable]?
        public var meta: TwilioServerlessContracts.API.V1.Services.Environments.Variables.Reply.List.Meta?

        public init(variables: [Twilio.Serverless.ServiceEnvironmentVariable]? = nil, meta: TwilioServerlessContracts.API.V1.Services.Environments.Variables.Reply.List.Meta? = nil) {
            self.variables = variables
            self.meta = meta
        }
    }
}

extension TwilioServerlessContracts.API.V1.Services.Environments.Variables.Reply.List {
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
