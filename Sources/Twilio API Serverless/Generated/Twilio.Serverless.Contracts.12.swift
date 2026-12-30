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
    public struct Functions: Functions.Interface, Sendable {
        public protocol Interface {
            var versions: TwilioServerlessContracts.API.V1.Services.Functions.Versions { get }
            func list(
                serviceSid: String,
                _ query: TwilioServerlessContracts.API.V1.Services.Functions.Request.ListQuery
            ) async throws(Twilio.Serverless.Failure) -> TwilioServerlessContracts.API.V1.Services.Functions.Reply.List
            func create(serviceSid: String, _ request: TwilioServerlessContracts.API.V1.Services.Functions.Request.Create) async throws(Twilio.Serverless.Failure) -> Twilio.Serverless.ServiceFunction
            func get(serviceSid: String, functionSid: String) async throws(Twilio.Serverless.Failure) -> Twilio.Serverless.ServiceFunction
            func update(
                serviceSid: String,
                functionSid: String,
                _ request: TwilioServerlessContracts.API.V1.Services.Functions.Request.Update
            ) async throws(Twilio.Serverless.Failure) -> Twilio.Serverless.ServiceFunction
            func delete(serviceSid: String, functionSid: String) async throws(Twilio.Serverless.Failure)
        }
    }
}

extension TwilioServerlessContracts.API.V1.Services.Functions: HTTP.Interface {}

extension TwilioServerlessContracts.API.V1.Services.Functions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "Functions"
        HTTP.Query.form(TwilioServerlessContracts.API.V1.Services.Functions.Request.ListQuery.self)
    }
}

extension TwilioServerlessContracts.API.V1.Services.Functions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.serviceSid
        "Functions"
        HTTP.Body.form(TwilioServerlessContracts.API.V1.Services.Functions.Request.Create.self)
    }
}

extension TwilioServerlessContracts.API.V1.Services.Functions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "Functions"
        \.functionSid
    }
}

extension TwilioServerlessContracts.API.V1.Services.Functions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.serviceSid
        "Functions"
        \.functionSid
        HTTP.Body.form(TwilioServerlessContracts.API.V1.Services.Functions.Request.Update.self)
    }
}

extension TwilioServerlessContracts.API.V1.Services.Functions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Services"
        \.serviceSid
        "Functions"
        \.functionSid
    }
}

extension TwilioServerlessContracts.API.V1.Services.Functions {
    public enum Request {}
}

extension TwilioServerlessContracts.API.V1.Services.Functions.Request {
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

extension TwilioServerlessContracts.API.V1.Services.Functions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String

        public init(friendlyName: String) {
            self.friendlyName = friendlyName
        }
    }
}

extension TwilioServerlessContracts.API.V1.Services.Functions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String

        public init(friendlyName: String) {
            self.friendlyName = friendlyName
        }
    }
}

extension TwilioServerlessContracts.API.V1.Services.Functions {
    public enum Reply {}
}

extension TwilioServerlessContracts.API.V1.Services.Functions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var functions: [Twilio.Serverless.ServiceFunction]?
        public var meta: TwilioServerlessContracts.API.V1.Services.Functions.Reply.List.Meta?

        public init(functions: [Twilio.Serverless.ServiceFunction]? = nil, meta: TwilioServerlessContracts.API.V1.Services.Functions.Reply.List.Meta? = nil) {
            self.functions = functions
            self.meta = meta
        }
    }
}

extension TwilioServerlessContracts.API.V1.Services.Functions.Reply.List {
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
