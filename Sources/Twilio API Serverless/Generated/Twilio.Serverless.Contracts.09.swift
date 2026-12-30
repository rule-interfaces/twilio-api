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

extension TwilioServerlessContracts.API.V1.Services {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Environments: Environments.Interface, Sendable {
        public protocol Interface {
            var deployments: TwilioServerlessContracts.API.V1.Services.Environments.Deployments { get }
            var logs: TwilioServerlessContracts.API.V1.Services.Environments.Logs { get }
            var variables: TwilioServerlessContracts.API.V1.Services.Environments.Variables { get }
            func list(
                serviceSid: String,
                _ query: TwilioServerlessContracts.API.V1.Services.Environments.Request.ListQuery
            ) async throws(Twilio.Serverless.Failure) -> TwilioServerlessContracts.API.V1.Services.Environments.Reply.List
            func create(
                serviceSid: String,
                _ request: TwilioServerlessContracts.API.V1.Services.Environments.Request.Create
            ) async throws(Twilio.Serverless.Failure) -> Twilio.Serverless.ServiceEnvironment
            func get(serviceSid: String, environmentSid: String) async throws(Twilio.Serverless.Failure) -> Twilio.Serverless.ServiceEnvironment
            func delete(serviceSid: String, environmentSid: String) async throws(Twilio.Serverless.Failure)
        }
    }
}

extension TwilioServerlessContracts.API.V1.Services.Environments: HTTP.Interface {}

extension TwilioServerlessContracts.API.V1.Services.Environments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "Environments"
        HTTP.Query.form(TwilioServerlessContracts.API.V1.Services.Environments.Request.ListQuery.self)
    }
}

extension TwilioServerlessContracts.API.V1.Services.Environments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.serviceSid
        "Environments"
        HTTP.Body.form(TwilioServerlessContracts.API.V1.Services.Environments.Request.Create.self)
    }
}

extension TwilioServerlessContracts.API.V1.Services.Environments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "Environments"
        \.environmentSid
    }
}

extension TwilioServerlessContracts.API.V1.Services.Environments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Services"
        \.serviceSid
        "Environments"
        \.environmentSid
    }
}

extension TwilioServerlessContracts.API.V1.Services.Environments {
    public enum Request {}
}

extension TwilioServerlessContracts.API.V1.Services.Environments.Request {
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

extension TwilioServerlessContracts.API.V1.Services.Environments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("UniqueName")
        public var uniqueName: String
        @Named("DomainSuffix")
        public var domainSuffix: String?

        public init(uniqueName: String, domainSuffix: String? = nil) {
            self.uniqueName = uniqueName
            self.domainSuffix = domainSuffix
        }
    }
}

extension TwilioServerlessContracts.API.V1.Services.Environments {
    public enum Reply {}
}

extension TwilioServerlessContracts.API.V1.Services.Environments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var environments: [Twilio.Serverless.ServiceEnvironment]?
        public var meta: TwilioServerlessContracts.API.V1.Services.Environments.Reply.List.Meta?

        public init(environments: [Twilio.Serverless.ServiceEnvironment]? = nil, meta: TwilioServerlessContracts.API.V1.Services.Environments.Reply.List.Meta? = nil) {
            self.environments = environments
            self.meta = meta
        }
    }
}

extension TwilioServerlessContracts.API.V1.Services.Environments.Reply.List {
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
