public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_API_Insights_Types

extension TwilioInsightsContracts.API.V2.Voice.Reports.PhoneNumbers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Outbound: Outbound.Interface, Sendable {
        public protocol Interface {
            func create(_ request: TwilioInsightsContracts.API.V2.Voice.Reports.PhoneNumbers.Outbound.Request.Create) async throws(Twilio.Insights.Failure) -> Twilio.Insights.V2CreateReportResponse
            func list(
                reportId: String,
                _ query: TwilioInsightsContracts.API.V2.Voice.Reports.PhoneNumbers.Outbound.Request.ListQuery
            ) async throws(Twilio.Insights.Failure) -> TwilioInsightsContracts.API.V2.Voice.Reports.PhoneNumbers.Outbound.Reply.List
        }
    }
}

extension TwilioInsightsContracts.API.V2.Voice.Reports.PhoneNumbers.Outbound: HTTP.Interface {}

extension TwilioInsightsContracts.API.V2.Voice.Reports.PhoneNumbers.Outbound.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Voice/Reports/PhoneNumbers/Outbound"
        HTTP.Body.json(TwilioInsightsContracts.API.V2.Voice.Reports.PhoneNumbers.Outbound.Request.Create.self)
    }
}

extension TwilioInsightsContracts.API.V2.Voice.Reports.PhoneNumbers.Outbound.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Voice/Reports/PhoneNumbers/Outbound"
        \.reportId
        HTTP.Query.form(TwilioInsightsContracts.API.V2.Voice.Reports.PhoneNumbers.Outbound.Request.ListQuery.self)
    }
}

extension TwilioInsightsContracts.API.V2.Voice.Reports.PhoneNumbers.Outbound {
    public enum Request {}
}

extension TwilioInsightsContracts.API.V2.Voice.Reports.PhoneNumbers.Outbound.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var timeRange: TwilioInsightsContracts.API.V2.Voice.Reports.PhoneNumbers.Outbound.Request.Create.TimeRange?
        public var filters: [Twilio.Insights.PhoneNumberReportFilter]?
        public var size: Int64?

        public init(
            timeRange: TwilioInsightsContracts.API.V2.Voice.Reports.PhoneNumbers.Outbound.Request.Create.TimeRange? = nil,
            filters: [Twilio.Insights.PhoneNumberReportFilter]? = nil,
            size: Int64? = nil
        ) {
            self.timeRange = timeRange
            self.filters = filters
            self.size = size
        }
    }
}

extension TwilioInsightsContracts.API.V2.Voice.Reports.PhoneNumbers.Outbound.Request {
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

extension TwilioInsightsContracts.API.V2.Voice.Reports.PhoneNumbers.Outbound {
    public enum Reply {}
}

extension TwilioInsightsContracts.API.V2.Voice.Reports.PhoneNumbers.Outbound.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var reports: [Twilio.Insights.V2OutboundPhoneNumberReport]?
        public var meta: TwilioInsightsContracts.API.V2.Voice.Reports.PhoneNumbers.Outbound.Reply.List.Meta?

        public init(reports: [Twilio.Insights.V2OutboundPhoneNumberReport]? = nil, meta: TwilioInsightsContracts.API.V2.Voice.Reports.PhoneNumbers.Outbound.Reply.List.Meta? = nil) {
            self.reports = reports
            self.meta = meta
        }
    }
}

extension TwilioInsightsContracts.API.V2.Voice.Reports.PhoneNumbers.Outbound.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeRange: Hashable, Sendable, JSON.Coded {
        public var startDatetime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endDatetime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(startDatetime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, endDatetime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.startDatetime = startDatetime
            self.endDatetime = endDatetime
        }
    }
}

extension TwilioInsightsContracts.API.V2.Voice.Reports.PhoneNumbers.Outbound.Reply.List {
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
