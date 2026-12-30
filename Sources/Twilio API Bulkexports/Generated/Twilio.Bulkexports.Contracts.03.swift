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
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_API_Bulkexports_Types

extension TwilioBulkexportsContracts.API.V1.Exports {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jobs: Jobs.Interface, Sendable {
        public protocol Interface {
            func list(
                resourceType: String,
                _ query: TwilioBulkexportsContracts.API.V1.Exports.Jobs.Request.ListQuery
            ) async throws(Twilio.Bulkexports.Failure) -> TwilioBulkexportsContracts.API.V1.Exports.Jobs.Reply.List
            func create(resourceType: String, _ request: TwilioBulkexportsContracts.API.V1.Exports.Jobs.Request.Create) async throws(Twilio.Bulkexports.Failure) -> Twilio.Bulkexports.ExportCustomJob
            func get(jobSid: String) async throws(Twilio.Bulkexports.Failure) -> Twilio.Bulkexports.ExportJob
            func delete(jobSid: String) async throws(Twilio.Bulkexports.Failure)
        }
    }
}

extension TwilioBulkexportsContracts.API.V1.Exports.Jobs: HTTP.Interface {}

extension TwilioBulkexportsContracts.API.V1.Exports.Jobs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/Exports/Jobs/{}")
        "v1/Exports"
        \.resourceType
        "Jobs"
        HTTP.Query.form(TwilioBulkexportsContracts.API.V1.Exports.Jobs.Request.ListQuery.self)
    }
}

extension TwilioBulkexportsContracts.API.V1.Exports.Jobs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Exports"
        \.resourceType
        "Jobs"
        HTTP.Body.form(TwilioBulkexportsContracts.API.V1.Exports.Jobs.Request.Create.self)
    }
}

extension TwilioBulkexportsContracts.API.V1.Exports.Jobs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Exports/Jobs"
        \.jobSid
    }
}

extension TwilioBulkexportsContracts.API.V1.Exports.Jobs.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Exports/Jobs"
        \.jobSid
    }
}

extension TwilioBulkexportsContracts.API.V1.Exports.Jobs {
    public enum Request {}
}

extension TwilioBulkexportsContracts.API.V1.Exports.Jobs.Request {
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

extension TwilioBulkexportsContracts.API.V1.Exports.Jobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("StartDay")
        public var startDay: String
        @Named("EndDay")
        public var endDay: String
        @Named("FriendlyName")
        public var friendlyName: String
        @Named("WebhookUrl")
        public var webhookUrl: String?
        @Named("WebhookMethod")
        public var webhookMethod: String?
        @Named("Email")
        public var email: String?

        public init(startDay: String, endDay: String, friendlyName: String, webhookUrl: String? = nil, webhookMethod: String? = nil, email: String? = nil) {
            self.startDay = startDay
            self.endDay = endDay
            self.friendlyName = friendlyName
            self.webhookUrl = webhookUrl
            self.webhookMethod = webhookMethod
            self.email = email
        }
    }
}

extension TwilioBulkexportsContracts.API.V1.Exports.Jobs {
    public enum Reply {}
}

extension TwilioBulkexportsContracts.API.V1.Exports.Jobs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var jobs: [Twilio.Bulkexports.ExportCustomJob]?
        public var meta: TwilioBulkexportsContracts.API.V1.Exports.Jobs.Reply.List.Meta?

        public init(jobs: [Twilio.Bulkexports.ExportCustomJob]? = nil, meta: TwilioBulkexportsContracts.API.V1.Exports.Jobs.Reply.List.Meta? = nil) {
            self.jobs = jobs
            self.meta = meta
        }
    }
}

extension TwilioBulkexportsContracts.API.V1.Exports.Jobs.Reply.List {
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
