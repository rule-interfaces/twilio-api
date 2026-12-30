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

extension TwilioVoiceContracts.API.V1.DialingPermissions.Countries {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct HighRiskSpecialPrefixes: HighRiskSpecialPrefixes.Interface, Sendable {
        public protocol Interface {
            func list(
                isoCode: String,
                _ query: TwilioVoiceContracts.API.V1.DialingPermissions.Countries.HighRiskSpecialPrefixes.Request.ListQuery
            ) async throws(Twilio.Voice.Failure) -> TwilioVoiceContracts.API.V1.DialingPermissions.Countries.HighRiskSpecialPrefixes.Reply.List
        }
    }
}

extension TwilioVoiceContracts.API.V1.DialingPermissions.Countries.HighRiskSpecialPrefixes: HTTP.Interface {}

extension TwilioVoiceContracts.API.V1.DialingPermissions.Countries.HighRiskSpecialPrefixes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/DialingPermissions/Countries"
        \.isoCode
        "HighRiskSpecialPrefixes"
        HTTP.Query.form(TwilioVoiceContracts.API.V1.DialingPermissions.Countries.HighRiskSpecialPrefixes.Request.ListQuery.self)
    }
}

extension TwilioVoiceContracts.API.V1.DialingPermissions.Countries.HighRiskSpecialPrefixes {
    public enum Request {}
}

extension TwilioVoiceContracts.API.V1.DialingPermissions.Countries.HighRiskSpecialPrefixes.Request {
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

extension TwilioVoiceContracts.API.V1.DialingPermissions.Countries.HighRiskSpecialPrefixes {
    public enum Reply {}
}

extension TwilioVoiceContracts.API.V1.DialingPermissions.Countries.HighRiskSpecialPrefixes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var content: [Twilio.Voice.DialingPermissionsCountryDialingPermissionsHrsPrefixes]?
        public var meta: TwilioVoiceContracts.API.V1.DialingPermissions.Countries.HighRiskSpecialPrefixes.Reply.List.Meta?

        public init(
            content: [Twilio.Voice.DialingPermissionsCountryDialingPermissionsHrsPrefixes]? = nil,
            meta: TwilioVoiceContracts.API.V1.DialingPermissions.Countries.HighRiskSpecialPrefixes.Reply.List.Meta? = nil
        ) {
            self.content = content
            self.meta = meta
        }
    }
}

extension TwilioVoiceContracts.API.V1.DialingPermissions.Countries.HighRiskSpecialPrefixes.Reply.List {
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
