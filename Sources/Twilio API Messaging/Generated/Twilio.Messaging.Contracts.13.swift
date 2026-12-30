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
public import Twilio_API_Messaging_Types

extension TwilioMessagingContracts.API.V1.A2p {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BrandRegistrations: BrandRegistrations.Interface, Sendable {
        public protocol Interface {
            var vettings: TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Vettings { get }
            func smsOtp(brandRegistrationSid: String) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1BrandRegistrationsBrandRegistrationOtp
            func list(
                _ query: TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Request.ListQuery
            ) async throws(Twilio.Messaging.Failure) -> TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Reply.List
            func create(_ request: TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Request.Create) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1BrandRegistrations
            func get(brandRegistrationSid: String) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1BrandRegistrations
            func update(brandRegistrationSid: String) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1BrandRegistrations
        }
    }
}

extension TwilioMessagingContracts.API.V1.A2p.BrandRegistrations: HTTP.Interface {}

extension TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.SmsOtp: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/a2p/BrandRegistrations"
        \.brandRegistrationSid
        "SmsOtp"
    }
}

extension TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/a2p/BrandRegistrations"
        HTTP.Query.form(TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Request.ListQuery.self)
    }
}

extension TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/a2p/BrandRegistrations"
        HTTP.Body.form(TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Request.Create.self)
    }
}

extension TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/a2p/BrandRegistrations"
        \.brandRegistrationSid
    }
}

extension TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/a2p/BrandRegistrations"
        \.brandRegistrationSid
    }
}

extension TwilioMessagingContracts.API.V1.A2p.BrandRegistrations {
    public enum Request {}
}

extension TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Request {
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

extension TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("CustomerProfileBundleSid")
        public var customerProfileBundleSid: String
        @Named("A2PProfileBundleSid")
        public var a2PProfileBundleSid: String
        @Named("BrandType")
        public var brandType: String?
        @Named("Mock")
        public var mock: Bool?
        @Named("SkipAutomaticSecVet")
        public var skipAutomaticSecVet: Bool?

        public init(customerProfileBundleSid: String, a2PProfileBundleSid: String, brandType: String? = nil, mock: Bool? = nil, skipAutomaticSecVet: Bool? = nil) {
            self.customerProfileBundleSid = customerProfileBundleSid
            self.a2PProfileBundleSid = a2PProfileBundleSid
            self.brandType = brandType
            self.mock = mock
            self.skipAutomaticSecVet = skipAutomaticSecVet
        }
    }
}

extension TwilioMessagingContracts.API.V1.A2p.BrandRegistrations {
    public enum Reply {}
}

extension TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Twilio.Messaging.V1BrandRegistrations]?
        public var meta: TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Reply.List.Meta?

        public init(data: [Twilio.Messaging.V1BrandRegistrations]? = nil, meta: TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Reply.List.Meta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}

extension TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Reply.List {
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
