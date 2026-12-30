public import Twilio_API_Insights_Types

extension Twilio.Insights.Path.V3.InsightsDomains.Conversations {
    public struct Query: Sendable {
        package let contract: TwilioInsightsContracts.API
    }
}

extension Twilio.Insights.Path.V3.InsightsDomains.Conversations {
    public var query: Twilio.Insights.Path.V3.InsightsDomains.Conversations.Query { .init(contract: contract) }
}

extension Twilio.Insights.Path.V3.InsightsDomains.Conversations.Query {
    public func get(pageToken: String) async throws(Twilio.Insights.Failure) -> Twilio.Insights.InsightsQueryResponse {
        try await self.contract.v3.insightsDomains.conversations.query.get(TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.Query.Request.GetQuery(pageToken: pageToken))
    }

    public func create(
        query: Twilio.Insights.QueryDefinition,
        pageSize: Int32? = nil,
        domain: String? = nil,
        properties: TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.Query.Request.Create.Properties? = nil
    ) async throws(Twilio.Insights.Failure) -> Twilio.Insights.InsightsQueryResponse {
        try await self.contract.v3.insightsDomains.conversations.query.create(
            TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.Query.Request.CreateQuery(pageSize: pageSize),
            TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.Query.Request.Create(query: query, domain: domain, properties: properties)
        )
    }
}
