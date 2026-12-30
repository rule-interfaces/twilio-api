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
public import Twilio_API_Content_Types

extension TwilioContentContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LegacyContent: LegacyContent.Interface, Sendable {
        public protocol Interface {
            func list(_ query: TwilioContentContracts.API.V1.LegacyContent.Request.ListQuery) async throws(Twilio.Content.Failure) -> TwilioContentContracts.API.V1.LegacyContent.Reply.List
        }
    }
}

extension TwilioContentContracts.API.V1.LegacyContent: HTTP.Interface {}

extension TwilioContentContracts.API.V1.LegacyContent.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/LegacyContent"
        HTTP.Query.form(TwilioContentContracts.API.V1.LegacyContent.Request.ListQuery.self)
    }
}

extension TwilioContentContracts.API.V1.LegacyContent {
    public enum Request {}
}

extension TwilioContentContracts.API.V1.LegacyContent.Request {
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

extension TwilioContentContracts.API.V1.LegacyContent {
    public enum Reply {}
}

extension TwilioContentContracts.API.V1.LegacyContent.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var contents: [Twilio.Content.LegacyContent]?
        public var meta: TwilioContentContracts.API.V1.LegacyContent.Reply.List.Meta?

        public init(contents: [Twilio.Content.LegacyContent]? = nil, meta: TwilioContentContracts.API.V1.LegacyContent.Reply.List.Meta? = nil) {
            self.contents = contents
            self.meta = meta
        }
    }
}

extension TwilioContentContracts.API.V1.LegacyContent.Reply.List {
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
