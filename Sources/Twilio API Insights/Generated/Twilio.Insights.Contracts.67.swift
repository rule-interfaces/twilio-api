public import Twilio_API_Insights_Types

extension Twilio.Insights.Path.V3.InsightsDomains.Conversations.QueryJob {
    public struct Results: Sendable {
        package let contract: TwilioInsightsContracts.API
        package let operationId: String
    }
}

extension Twilio.Insights.Path.V3.InsightsDomains.Conversations.QueryJob {
    public var results: Twilio.Insights.Path.V3.InsightsDomains.Conversations.QueryJob.Results { .init(contract: contract, operationId: operationId) }
}

extension Twilio.Insights.Path.V3.InsightsDomains.Conversations.QueryJob.Results {
    public func get(pageSize: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Insights.Failure) -> Twilio.Insights.InsightsQueryResponse {
        try await self.contract.v3.insightsDomains.conversations.queryJobs.results.get(
            operationId: self.operationId,
            TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Results.Request.GetQuery(pageSize: pageSize, pageToken: pageToken)
        )
    }
}
