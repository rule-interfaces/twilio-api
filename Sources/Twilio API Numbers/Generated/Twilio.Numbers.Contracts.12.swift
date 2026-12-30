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
public import Twilio_API_Numbers_Types

extension TwilioNumbersContracts.API.V1.SigningRequest {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configuration: Configuration.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: TwilioNumbersContracts.API.V1.SigningRequest.Configuration.Request.ListQuery
            ) async throws(Twilio.Numbers.Failure) -> TwilioNumbersContracts.API.V1.SigningRequest.Configuration.Reply.List
            func create(_ request: JSON) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V1SigningRequestConfiguration
        }
    }
}

extension TwilioNumbersContracts.API.V1.SigningRequest.Configuration: HTTP.Interface {}

extension TwilioNumbersContracts.API.V1.SigningRequest.Configuration.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/SigningRequest/Configuration"
        HTTP.Query.form(TwilioNumbersContracts.API.V1.SigningRequest.Configuration.Request.ListQuery.self)
    }
}

extension TwilioNumbersContracts.API.V1.SigningRequest.Configuration.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/SigningRequest/Configuration"
        HTTP.Body.json(JSON.self)
    }
}

extension TwilioNumbersContracts.API.V1.SigningRequest.Configuration {
    public enum Request {}
}

extension TwilioNumbersContracts.API.V1.SigningRequest.Configuration.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Country")
        public var country: String?
        @Named("Product")
        public var product: String?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(country: String? = nil, product: String? = nil, pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.country = country
            self.product = product
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioNumbersContracts.API.V1.SigningRequest.Configuration {
    public enum Reply {}
}

extension TwilioNumbersContracts.API.V1.SigningRequest.Configuration.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var configurations: [Twilio.Numbers.V1SigningRequestConfiguration]?
        public var meta: TwilioNumbersContracts.API.V1.SigningRequest.Configuration.Reply.List.Meta?

        public init(configurations: [Twilio.Numbers.V1SigningRequestConfiguration]? = nil, meta: TwilioNumbersContracts.API.V1.SigningRequest.Configuration.Reply.List.Meta? = nil) {
            self.configurations = configurations
            self.meta = meta
        }
    }
}

extension TwilioNumbersContracts.API.V1.SigningRequest.Configuration.Reply.List {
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
