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

extension TwilioServerlessContracts.API.V1.Services.Functions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            var content: TwilioServerlessContracts.API.V1.Services.Functions.Versions.Content { get }
            func list(
                serviceSid: String,
                functionSid: String,
                _ query: TwilioServerlessContracts.API.V1.Services.Functions.Versions.Request.ListQuery
            ) async throws(Twilio.Serverless.Failure) -> TwilioServerlessContracts.API.V1.Services.Functions.Versions.Reply.List
            func get(serviceSid: String, functionSid: String, sid: String) async throws(Twilio.Serverless.Failure) -> Twilio.Serverless.ServiceFunctionVersion
        }
    }
}

extension TwilioServerlessContracts.API.V1.Services.Functions.Versions: HTTP.Interface {}

extension TwilioServerlessContracts.API.V1.Services.Functions.Versions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "Functions"
        \.functionSid
        "Versions"
        HTTP.Query.form(TwilioServerlessContracts.API.V1.Services.Functions.Versions.Request.ListQuery.self)
    }
}

extension TwilioServerlessContracts.API.V1.Services.Functions.Versions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "Functions"
        \.functionSid
        "Versions"
        \.sid
    }
}

extension TwilioServerlessContracts.API.V1.Services.Functions.Versions {
    public enum Request {}
}

extension TwilioServerlessContracts.API.V1.Services.Functions.Versions.Request {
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

extension TwilioServerlessContracts.API.V1.Services.Functions.Versions {
    public enum Reply {}
}

extension TwilioServerlessContracts.API.V1.Services.Functions.Versions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var functionVersions: [Twilio.Serverless.ServiceFunctionVersion]?
        public var meta: TwilioServerlessContracts.API.V1.Services.Functions.Versions.Reply.List.Meta?

        public init(functionVersions: [Twilio.Serverless.ServiceFunctionVersion]? = nil, meta: TwilioServerlessContracts.API.V1.Services.Functions.Versions.Reply.List.Meta? = nil) {
            self.functionVersions = functionVersions
            self.meta = meta
        }
    }
}

extension TwilioServerlessContracts.API.V1.Services.Functions.Versions.Reply.List {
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
