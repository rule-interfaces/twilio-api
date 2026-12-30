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
public import Twilio_API_Verify_Types

extension TwilioVerifyContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Templates: Templates.Interface, Sendable {
        public protocol Interface {
            func list(_ query: TwilioVerifyContracts.API.V2.Templates.Request.ListQuery) async throws(Twilio.Verify.Failure) -> TwilioVerifyContracts.API.V2.Templates.Reply.List
        }
    }
}

extension TwilioVerifyContracts.API.V2.Templates: HTTP.Interface {}

extension TwilioVerifyContracts.API.V2.Templates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Templates"
        HTTP.Query.form(TwilioVerifyContracts.API.V2.Templates.Request.ListQuery.self)
    }
}

extension TwilioVerifyContracts.API.V2.Templates {
    public enum Request {}
}

extension TwilioVerifyContracts.API.V2.Templates.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(friendlyName: String? = nil, pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.friendlyName = friendlyName
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioVerifyContracts.API.V2.Templates {
    public enum Reply {}
}

extension TwilioVerifyContracts.API.V2.Templates.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var templates: [Twilio.Verify.VerificationTemplate]?
        public var meta: TwilioVerifyContracts.API.V2.Templates.Reply.List.Meta?

        public init(templates: [Twilio.Verify.VerificationTemplate]? = nil, meta: TwilioVerifyContracts.API.V2.Templates.Reply.List.Meta? = nil) {
            self.templates = templates
            self.meta = meta
        }
    }
}

extension TwilioVerifyContracts.API.V2.Templates.Reply.List {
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
