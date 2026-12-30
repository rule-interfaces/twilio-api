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
public import Twilio_API_Voice_Types

extension TwilioVoiceContracts.API.V1.DialingPermissions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Countries: Countries.Interface, Sendable {
        public protocol Interface {
            var highRiskSpecialPrefixes: TwilioVoiceContracts.API.V1.DialingPermissions.Countries.HighRiskSpecialPrefixes { get }
            func get(isoCode: String) async throws(Twilio.Voice.Failure) -> Twilio.Voice.DialingPermissionsCountryInstance
            func list(
                _ query: TwilioVoiceContracts.API.V1.DialingPermissions.Countries.Request.ListQuery
            ) async throws(Twilio.Voice.Failure) -> TwilioVoiceContracts.API.V1.DialingPermissions.Countries.Reply.List
        }
    }
}

extension TwilioVoiceContracts.API.V1.DialingPermissions.Countries: HTTP.Interface {}

extension TwilioVoiceContracts.API.V1.DialingPermissions.Countries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/DialingPermissions/Countries"
        \.isoCode
    }
}

extension TwilioVoiceContracts.API.V1.DialingPermissions.Countries.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/DialingPermissions/Countries"
        HTTP.Query.form(TwilioVoiceContracts.API.V1.DialingPermissions.Countries.Request.ListQuery.self)
    }
}

extension TwilioVoiceContracts.API.V1.DialingPermissions.Countries {
    public enum Request {}
}

extension TwilioVoiceContracts.API.V1.DialingPermissions.Countries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("IsoCode")
        public var isoCode: String?
        @Named("Continent")
        public var continent: String?
        @Named("CountryCode")
        public var countryCode: String?
        @Named("LowRiskNumbersEnabled")
        public var lowRiskNumbersEnabled: Bool?
        @Named("HighRiskSpecialNumbersEnabled")
        public var highRiskSpecialNumbersEnabled: Bool?
        @Named("HighRiskTollfraudNumbersEnabled")
        public var highRiskTollfraudNumbersEnabled: Bool?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(
            isoCode: String? = nil,
            continent: String? = nil,
            countryCode: String? = nil,
            lowRiskNumbersEnabled: Bool? = nil,
            highRiskSpecialNumbersEnabled: Bool? = nil,
            highRiskTollfraudNumbersEnabled: Bool? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.isoCode = isoCode
            self.continent = continent
            self.countryCode = countryCode
            self.lowRiskNumbersEnabled = lowRiskNumbersEnabled
            self.highRiskSpecialNumbersEnabled = highRiskSpecialNumbersEnabled
            self.highRiskTollfraudNumbersEnabled = highRiskTollfraudNumbersEnabled
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioVoiceContracts.API.V1.DialingPermissions.Countries {
    public enum Reply {}
}

extension TwilioVoiceContracts.API.V1.DialingPermissions.Countries.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var content: [Twilio.Voice.DialingPermissionsCountry]?
        public var meta: TwilioVoiceContracts.API.V1.DialingPermissions.Countries.Reply.List.Meta?

        public init(content: [Twilio.Voice.DialingPermissionsCountry]? = nil, meta: TwilioVoiceContracts.API.V1.DialingPermissions.Countries.Reply.List.Meta? = nil) {
            self.content = content
            self.meta = meta
        }
    }
}

extension TwilioVoiceContracts.API.V1.DialingPermissions.Countries.Reply.List {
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
