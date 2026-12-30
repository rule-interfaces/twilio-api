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

extension TwilioProxyContracts.API.V1.Services {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PhoneNumbers: PhoneNumbers.Interface, Sendable {
        public protocol Interface {
            func list(
                serviceSid: String,
                _ query: TwilioProxyContracts.API.V1.Services.PhoneNumbers.Request.ListQuery
            ) async throws(Twilio.Proxy.Failure) -> TwilioProxyContracts.API.V1.Services.PhoneNumbers.Reply.List
            func create(serviceSid: String, _ request: TwilioProxyContracts.API.V1.Services.PhoneNumbers.Request.Create) async throws(Twilio.Proxy.Failure) -> Twilio.Proxy.ServicePhoneNumber
            func get(serviceSid: String, sid: String) async throws(Twilio.Proxy.Failure) -> Twilio.Proxy.ServicePhoneNumber
            func update(
                serviceSid: String,
                sid: String,
                _ request: TwilioProxyContracts.API.V1.Services.PhoneNumbers.Request.Update
            ) async throws(Twilio.Proxy.Failure) -> Twilio.Proxy.ServicePhoneNumber
            func delete(serviceSid: String, sid: String) async throws(Twilio.Proxy.Failure)
        }
    }
}

extension TwilioProxyContracts.API.V1.Services.PhoneNumbers: HTTP.Interface {}

extension TwilioProxyContracts.API.V1.Services.PhoneNumbers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "PhoneNumbers"
        HTTP.Query.form(TwilioProxyContracts.API.V1.Services.PhoneNumbers.Request.ListQuery.self)
    }
}

extension TwilioProxyContracts.API.V1.Services.PhoneNumbers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.serviceSid
        "PhoneNumbers"
        HTTP.Body.form(TwilioProxyContracts.API.V1.Services.PhoneNumbers.Request.Create.self)
    }
}

extension TwilioProxyContracts.API.V1.Services.PhoneNumbers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "PhoneNumbers"
        \.sid
    }
}

extension TwilioProxyContracts.API.V1.Services.PhoneNumbers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.serviceSid
        "PhoneNumbers"
        \.sid
        HTTP.Body.form(TwilioProxyContracts.API.V1.Services.PhoneNumbers.Request.Update.self)
    }
}

extension TwilioProxyContracts.API.V1.Services.PhoneNumbers.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Services"
        \.serviceSid
        "PhoneNumbers"
        \.sid
    }
}

extension TwilioProxyContracts.API.V1.Services.PhoneNumbers {
    public enum Request {}
}

extension TwilioProxyContracts.API.V1.Services.PhoneNumbers.Request {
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

extension TwilioProxyContracts.API.V1.Services.PhoneNumbers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("Sid")
        public var sid: String?
        @Named("PhoneNumber")
        public var phoneNumber: String?
        @Named("IsReserved")
        public var isReserved: Bool?

        public init(sid: String? = nil, phoneNumber: String? = nil, isReserved: Bool? = nil) {
            self.sid = sid
            self.phoneNumber = phoneNumber
            self.isReserved = isReserved
        }
    }
}

extension TwilioProxyContracts.API.V1.Services.PhoneNumbers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("IsReserved")
        public var isReserved: Bool?

        public init(isReserved: Bool? = nil) {
            self.isReserved = isReserved
        }
    }
}

extension TwilioProxyContracts.API.V1.Services.PhoneNumbers {
    public enum Reply {}
}

extension TwilioProxyContracts.API.V1.Services.PhoneNumbers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var phoneNumbers: [Twilio.Proxy.ServicePhoneNumber]?
        public var meta: TwilioProxyContracts.API.V1.Services.PhoneNumbers.Reply.List.Meta?

        public init(phoneNumbers: [Twilio.Proxy.ServicePhoneNumber]? = nil, meta: TwilioProxyContracts.API.V1.Services.PhoneNumbers.Reply.List.Meta? = nil) {
            self.phoneNumbers = phoneNumbers
            self.meta = meta
        }
    }
}

extension TwilioProxyContracts.API.V1.Services.PhoneNumbers.Reply.List {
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
