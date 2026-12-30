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
public import Twilio_API_Pricing_Types

extension TwilioPricingContracts.API.V1.PhoneNumbers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Countries: Countries.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: TwilioPricingContracts.API.V1.PhoneNumbers.Countries.Request.ListQuery
            ) async throws(Twilio.Pricing.Failure) -> TwilioPricingContracts.API.V1.PhoneNumbers.Countries.Reply.List
            func get(isoCountry: String) async throws(Twilio.Pricing.Failure) -> Twilio.Pricing.V1PhoneNumberCountryInstance
        }
    }
}

extension TwilioPricingContracts.API.V1.PhoneNumbers.Countries: HTTP.Interface {}

extension TwilioPricingContracts.API.V1.PhoneNumbers.Countries.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/PhoneNumbers/Countries"
        HTTP.Query.form(TwilioPricingContracts.API.V1.PhoneNumbers.Countries.Request.ListQuery.self)
    }
}

extension TwilioPricingContracts.API.V1.PhoneNumbers.Countries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/PhoneNumbers/Countries"
        \.isoCountry
    }
}

extension TwilioPricingContracts.API.V1.PhoneNumbers.Countries {
    public enum Request {}
}

extension TwilioPricingContracts.API.V1.PhoneNumbers.Countries.Request {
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

extension TwilioPricingContracts.API.V1.PhoneNumbers.Countries {
    public enum Reply {}
}

extension TwilioPricingContracts.API.V1.PhoneNumbers.Countries.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var countries: [Twilio.Pricing.V1PhoneNumberCountry]?
        public var meta: TwilioPricingContracts.API.V1.PhoneNumbers.Countries.Reply.List.Meta?

        public init(countries: [Twilio.Pricing.V1PhoneNumberCountry]? = nil, meta: TwilioPricingContracts.API.V1.PhoneNumbers.Countries.Reply.List.Meta? = nil) {
            self.countries = countries
            self.meta = meta
        }
    }
}

extension TwilioPricingContracts.API.V1.PhoneNumbers.Countries.Reply.List {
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
