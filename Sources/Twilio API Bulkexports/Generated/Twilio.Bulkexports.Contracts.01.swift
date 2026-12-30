public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_API_Bulkexports_Types

extension TwilioBulkexportsContracts.API.V1.Exports {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Days: Days.Interface, Sendable {
        public protocol Interface {
            func get(resourceType: String, day: String) async throws(Twilio.Bulkexports.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Twilio.Bulkexports.ExportDayInstance?>
            func list(
                resourceType: String,
                _ query: TwilioBulkexportsContracts.API.V1.Exports.Days.Request.ListQuery
            ) async throws(Twilio.Bulkexports.Failure) -> TwilioBulkexportsContracts.API.V1.Exports.Days.Reply.List
        }
    }
}

extension TwilioBulkexportsContracts.API.V1.Exports.Days: HTTP.Interface {}

extension TwilioBulkexportsContracts.API.V1.Exports.Days.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Exports"
        \.resourceType
        "Days"
        \.day
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Followed<HTTP.Reply.JSON<Twilio.Bulkexports.ExportDayInstance.Codec>>>, Twilio.Bulkexports.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Followed(HTTP.Reply.JSON(Twilio.Bulkexports.ExportDayInstance.coder)), redirects: true), or: Twilio.Bulkexports.Failure.refusal)
    }
}

extension TwilioBulkexportsContracts.API.V1.Exports.Days.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/Exports/Jobs/{}")
        "v1/Exports"
        \.resourceType
        "Days"
        HTTP.Query.form(TwilioBulkexportsContracts.API.V1.Exports.Days.Request.ListQuery.self)
    }
}

extension TwilioBulkexportsContracts.API.V1.Exports.Days {
    public enum Request {}
}

extension TwilioBulkexportsContracts.API.V1.Exports.Days.Request {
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

extension TwilioBulkexportsContracts.API.V1.Exports.Days {
    public enum Reply {}
}

extension TwilioBulkexportsContracts.API.V1.Exports.Days.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var days: [Twilio.Bulkexports.ExportDay]?
        public var meta: TwilioBulkexportsContracts.API.V1.Exports.Days.Reply.List.Meta?

        public init(days: [Twilio.Bulkexports.ExportDay]? = nil, meta: TwilioBulkexportsContracts.API.V1.Exports.Days.Reply.List.Meta? = nil) {
            self.days = days
            self.meta = meta
        }
    }
}

extension TwilioBulkexportsContracts.API.V1.Exports.Days.Reply.List {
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
