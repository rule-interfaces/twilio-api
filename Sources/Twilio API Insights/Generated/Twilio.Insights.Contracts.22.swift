import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_API_Insights_Types

extension TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Results: Results.Interface, Sendable {
        public protocol Interface {
            func get(
                operationId: String,
                _ query: TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Results.Request.GetQuery
            ) async throws(Twilio.Insights.Failure) -> Twilio.Insights.InsightsQueryResponse
        }
    }
}

extension TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Results: HTTP.Interface {}

extension TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Results.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/InsightsDomains/Conversations/QueryJobs"
        \.operationId
        "Results"
        HTTP.Query.form(TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Results.Request.GetQuery.self)
    }
}

extension TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Results {
    public enum Request {}
}

extension TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Results.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?

        public init(pageSize: Int64? = nil, pageToken: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}
