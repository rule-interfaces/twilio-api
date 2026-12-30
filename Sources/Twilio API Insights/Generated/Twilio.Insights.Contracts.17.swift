public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Twilio_API_Insights_Types

extension TwilioInsightsContracts.API.V2.Voice {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reports: Reports.Interface, Sendable {
        public protocol Interface {
            var phoneNumbers: TwilioInsightsContracts.API.V2.Voice.Reports.PhoneNumbers { get }
            func create(_ request: TwilioInsightsContracts.API.V2.Voice.Reports.Request.Create) async throws(Twilio.Insights.Failure) -> Twilio.Insights.V2CreateReportResponse
            func get(reportId: String) async throws(Twilio.Insights.Failure) -> Twilio.Insights.V2AccountReport
        }
    }
}

extension TwilioInsightsContracts.API.V2.Voice.Reports: HTTP.Interface {}

extension TwilioInsightsContracts.API.V2.Voice.Reports.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Voice/Reports"
        HTTP.Body.json(TwilioInsightsContracts.API.V2.Voice.Reports.Request.Create.self)
    }
}

extension TwilioInsightsContracts.API.V2.Voice.Reports.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Voice/Reports"
        \.reportId
    }
}

extension TwilioInsightsContracts.API.V2.Voice.Reports {
    public enum Request {}
}

extension TwilioInsightsContracts.API.V2.Voice.Reports.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var timeRange: TwilioInsightsContracts.API.V2.Voice.Reports.Request.Create.TimeRange?
        public var filters: [Twilio.Insights.ReportFilter]?

        public init(timeRange: TwilioInsightsContracts.API.V2.Voice.Reports.Request.Create.TimeRange? = nil, filters: [Twilio.Insights.ReportFilter]? = nil) {
            self.timeRange = timeRange
            self.filters = filters
        }
    }
}

extension TwilioInsightsContracts.API.V2.Voice.Reports.Request.Create {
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
