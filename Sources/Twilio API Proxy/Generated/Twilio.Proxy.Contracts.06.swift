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
public import Twilio_API_Proxy_Types

extension TwilioProxyContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Services: Services.Interface, Sendable {
        public protocol Interface {
            var sessions: TwilioProxyContracts.API.V1.Services.Sessions { get }
            var phoneNumbers: TwilioProxyContracts.API.V1.Services.PhoneNumbers { get }
            func list(_ query: TwilioProxyContracts.API.V1.Services.Request.ListQuery) async throws(Twilio.Proxy.Failure) -> TwilioProxyContracts.API.V1.Services.Reply.List
            func create(_ request: TwilioProxyContracts.API.V1.Services.Request.Create) async throws(Twilio.Proxy.Failure) -> Twilio.Proxy.Service
            func get(serviceSid: String) async throws(Twilio.Proxy.Failure) -> Twilio.Proxy.Service
            func update(serviceSid: String, _ request: TwilioProxyContracts.API.V1.Services.Request.Update) async throws(Twilio.Proxy.Failure) -> Twilio.Proxy.Service
            func delete(serviceSid: String) async throws(Twilio.Proxy.Failure)
        }
    }
}

extension TwilioProxyContracts.API.V1.Services: HTTP.Interface {}

extension TwilioProxyContracts.API.V1.Services.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        HTTP.Query.form(TwilioProxyContracts.API.V1.Services.Request.ListQuery.self)
    }
}

extension TwilioProxyContracts.API.V1.Services.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        HTTP.Body.form(TwilioProxyContracts.API.V1.Services.Request.Create.self)
    }
}

extension TwilioProxyContracts.API.V1.Services.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
    }
}

extension TwilioProxyContracts.API.V1.Services.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.serviceSid
        HTTP.Body.form(TwilioProxyContracts.API.V1.Services.Request.Update.self)
    }
}

extension TwilioProxyContracts.API.V1.Services.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Services"
        \.serviceSid
    }
}

extension TwilioProxyContracts.API.V1.Services {
    public enum Request {}
}

extension TwilioProxyContracts.API.V1.Services.Request {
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

extension TwilioProxyContracts.API.V1.Services.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("UniqueName")
        public var uniqueName: String
        @Named("DefaultTtl")
        public var defaultTtl: Int64?
        @Named("CallbackUrl")
        public var callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("GeoMatchLevel")
        public var geoMatchLevel: TwilioProxyContracts.API.V1.Services.Request.Create.GeoMatchLevel?
        @Named("NumberSelectionBehavior")
        public var numberSelectionBehavior: TwilioProxyContracts.API.V1.Services.Request.Create.NumberSelectionBehavior?
        @Named("InterceptCallbackUrl")
        public var interceptCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("OutOfSessionCallbackUrl")
        public var outOfSessionCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("ChatInstanceSid")
        public var chatInstanceSid: String?

        public init(
            uniqueName: String,
            defaultTtl: Int64? = nil,
            callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            geoMatchLevel: TwilioProxyContracts.API.V1.Services.Request.Create.GeoMatchLevel? = nil,
            numberSelectionBehavior: TwilioProxyContracts.API.V1.Services.Request.Create.NumberSelectionBehavior? = nil,
            interceptCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            outOfSessionCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            chatInstanceSid: String? = nil
        ) {
            self.uniqueName = uniqueName
            self.defaultTtl = defaultTtl
            self.callbackUrl = callbackUrl
            self.geoMatchLevel = geoMatchLevel
            self.numberSelectionBehavior = numberSelectionBehavior
            self.interceptCallbackUrl = interceptCallbackUrl
            self.outOfSessionCallbackUrl = outOfSessionCallbackUrl
            self.chatInstanceSid = chatInstanceSid
        }
    }
}

extension TwilioProxyContracts.API.V1.Services.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("UniqueName")
        public var uniqueName: String?
        @Named("DefaultTtl")
        public var defaultTtl: Int64?
        @Named("CallbackUrl")
        public var callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("GeoMatchLevel")
        public var geoMatchLevel: TwilioProxyContracts.API.V1.Services.Request.Update.GeoMatchLevel?
        @Named("NumberSelectionBehavior")
        public var numberSelectionBehavior: TwilioProxyContracts.API.V1.Services.Request.Update.NumberSelectionBehavior?
        @Named("InterceptCallbackUrl")
        public var interceptCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("OutOfSessionCallbackUrl")
        public var outOfSessionCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("ChatInstanceSid")
        public var chatInstanceSid: String?

        public init(
            uniqueName: String? = nil,
            defaultTtl: Int64? = nil,
            callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            geoMatchLevel: TwilioProxyContracts.API.V1.Services.Request.Update.GeoMatchLevel? = nil,
            numberSelectionBehavior: TwilioProxyContracts.API.V1.Services.Request.Update.NumberSelectionBehavior? = nil,
            interceptCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            outOfSessionCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            chatInstanceSid: String? = nil
        ) {
            self.uniqueName = uniqueName
            self.defaultTtl = defaultTtl
            self.callbackUrl = callbackUrl
            self.geoMatchLevel = geoMatchLevel
            self.numberSelectionBehavior = numberSelectionBehavior
            self.interceptCallbackUrl = interceptCallbackUrl
            self.outOfSessionCallbackUrl = outOfSessionCallbackUrl
            self.chatInstanceSid = chatInstanceSid
        }
    }
}

extension TwilioProxyContracts.API.V1.Services {
    public enum Reply {}
}

extension TwilioProxyContracts.API.V1.Services.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var services: [Twilio.Proxy.Service]?
        public var meta: TwilioProxyContracts.API.V1.Services.Reply.List.Meta?

        public init(services: [Twilio.Proxy.Service]? = nil, meta: TwilioProxyContracts.API.V1.Services.Reply.List.Meta? = nil) {
            self.services = services
            self.meta = meta
        }
    }
}

extension TwilioProxyContracts.API.V1.Services.Reply.List {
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

extension TwilioProxyContracts.API.V1.Services.Request.Create.GeoMatchLevel {
    public var description: String { rawValue }
}

extension TwilioProxyContracts.API.V1.Services.Request.Create.NumberSelectionBehavior {
    public var description: String { rawValue }
}

extension TwilioProxyContracts.API.V1.Services.Request.Create {
    public enum GeoMatchLevel: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case areaCode = "area-code"
        case overlay
        case radius
        case country
    }
}

extension TwilioProxyContracts.API.V1.Services.Request.Create {
    public enum NumberSelectionBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case avoidSticky = "avoid-sticky"
        case preferSticky = "prefer-sticky"
    }
}

extension TwilioProxyContracts.API.V1.Services.Request.Update.GeoMatchLevel {
    public var description: String { rawValue }
}

extension TwilioProxyContracts.API.V1.Services.Request.Update.NumberSelectionBehavior {
    public var description: String { rawValue }
}

extension TwilioProxyContracts.API.V1.Services.Request.Update {
    public enum GeoMatchLevel: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case areaCode = "area-code"
        case overlay
        case radius
        case country
    }
}

extension TwilioProxyContracts.API.V1.Services.Request.Update {
    public enum NumberSelectionBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case avoidSticky = "avoid-sticky"
        case preferSticky = "prefer-sticky"
    }
}
