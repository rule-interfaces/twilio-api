import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_API_Insights_Types

extension TwilioInsightsContracts.API.V3.InsightsDomains.Conversations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            func get(_ query: TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.Query.Request.GetQuery) async throws(Twilio.Insights.Failure) -> Twilio.Insights.InsightsQueryResponse
            func create(
                _ query: TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.Query.Request.CreateQuery,
                _ request: TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.Query.Request.Create
            ) async throws(Twilio.Insights.Failure) -> Twilio.Insights.InsightsQueryResponse
        }
    }
}

extension TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.Query: HTTP.Interface {}

extension TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.Query.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/InsightsDomains/Conversations/Query"
        HTTP.Query.form(TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.Query.Request.GetQuery.self)
    }
}

extension TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.Query.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/InsightsDomains/Conversations/Query"
        HTTP.Query.form(TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.Query.Request.CreateQuery.self)
        HTTP.Body.json(TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.Query.Request.Create.self)
    }
}

extension TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.Query {
    public enum Request {}
}

extension TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.Query.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("pageToken")
        public var pageToken: String

        public init(pageToken: String) {
            self.pageToken = pageToken
        }
    }
}

extension TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.Query.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int32?

        public init(pageSize: Int32? = nil) {
            self.pageSize = pageSize
        }
    }
}

extension TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.Query.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var query: Twilio.Insights.QueryDefinition
        public var domain: String?
        public var properties: TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.Query.Request.Create.Properties?

        public init(query: Twilio.Insights.QueryDefinition, domain: String? = nil, properties: TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.Query.Request.Create.Properties? = nil) {
            self.query = query
            self.domain = domain
            self.properties = properties
        }
    }
}

extension TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.Query.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        public var timezone: String?

        public init(timezone: String? = nil) {
            self.timezone = timezone
        }
    }
}
