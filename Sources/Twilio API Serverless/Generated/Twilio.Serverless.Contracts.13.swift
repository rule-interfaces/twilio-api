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

extension TwilioServerlessContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Services: Services.Interface, Sendable {
        public protocol Interface {
            var assets: TwilioServerlessContracts.API.V1.Services.Assets { get }
            var builds: TwilioServerlessContracts.API.V1.Services.Builds { get }
            var environments: TwilioServerlessContracts.API.V1.Services.Environments { get }
            var functions: TwilioServerlessContracts.API.V1.Services.Functions { get }
            func list(_ query: TwilioServerlessContracts.API.V1.Services.Request.ListQuery) async throws(Twilio.Serverless.Failure) -> TwilioServerlessContracts.API.V1.Services.Reply.List
            func create(_ request: TwilioServerlessContracts.API.V1.Services.Request.Create) async throws(Twilio.Serverless.Failure) -> Twilio.Serverless.Service
            func get(serviceSid: String) async throws(Twilio.Serverless.Failure) -> Twilio.Serverless.Service
            func update(serviceSid: String, _ request: TwilioServerlessContracts.API.V1.Services.Request.Update) async throws(Twilio.Serverless.Failure) -> Twilio.Serverless.Service
            func delete(serviceSid: String) async throws(Twilio.Serverless.Failure)
        }
    }
}

extension TwilioServerlessContracts.API.V1.Services: HTTP.Interface {}

extension TwilioServerlessContracts.API.V1.Services.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        HTTP.Query.form(TwilioServerlessContracts.API.V1.Services.Request.ListQuery.self)
    }
}

extension TwilioServerlessContracts.API.V1.Services.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        HTTP.Body.form(TwilioServerlessContracts.API.V1.Services.Request.Create.self)
    }
}

extension TwilioServerlessContracts.API.V1.Services.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
    }
}

extension TwilioServerlessContracts.API.V1.Services.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.serviceSid
        HTTP.Body.form(TwilioServerlessContracts.API.V1.Services.Request.Update.self)
    }
}

extension TwilioServerlessContracts.API.V1.Services.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Services"
        \.serviceSid
    }
}

extension TwilioServerlessContracts.API.V1.Services {
    public enum Request {}
}

extension TwilioServerlessContracts.API.V1.Services.Request {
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

extension TwilioServerlessContracts.API.V1.Services.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("UniqueName")
        public var uniqueName: String
        @Named("FriendlyName")
        public var friendlyName: String
        @Named("IncludeCredentials")
        public var includeCredentials: Bool?
        @Named("UiEditable")
        public var uiEditable: Bool?

        public init(uniqueName: String, friendlyName: String, includeCredentials: Bool? = nil, uiEditable: Bool? = nil) {
            self.uniqueName = uniqueName
            self.friendlyName = friendlyName
            self.includeCredentials = includeCredentials
            self.uiEditable = uiEditable
        }
    }
}

extension TwilioServerlessContracts.API.V1.Services.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("IncludeCredentials")
        public var includeCredentials: Bool?
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("UiEditable")
        public var uiEditable: Bool?

        public init(includeCredentials: Bool? = nil, friendlyName: String? = nil, uiEditable: Bool? = nil) {
            self.includeCredentials = includeCredentials
            self.friendlyName = friendlyName
            self.uiEditable = uiEditable
        }
    }
}

extension TwilioServerlessContracts.API.V1.Services {
    public enum Reply {}
}

extension TwilioServerlessContracts.API.V1.Services.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var services: [Twilio.Serverless.Service]?
        public var meta: TwilioServerlessContracts.API.V1.Services.Reply.List.Meta?

        public init(services: [Twilio.Serverless.Service]? = nil, meta: TwilioServerlessContracts.API.V1.Services.Reply.List.Meta? = nil) {
            self.services = services
            self.meta = meta
        }
    }
}

extension TwilioServerlessContracts.API.V1.Services.Reply.List {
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
