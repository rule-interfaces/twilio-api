public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Insights_Types

extension Twilio.Insights.Path.V3.InsightsDomains.Conversations {
    public struct QueryJob: Sendable {
        package let contract: TwilioInsightsContracts.API
        package let operationId: String
    }
}

extension Twilio.Insights.Path.V3.InsightsDomains.Conversations {
    public func queryJob(_ operationId: String) -> Twilio.Insights.Path.V3.InsightsDomains.Conversations.QueryJob { .init(contract: contract, operationId: operationId) }
}

extension Twilio.Insights.Path.V3.InsightsDomains.Conversations.QueryJob {
    public func get() async throws(Twilio.Insights.Failure) -> Twilio.Insights.QueryJobStatusResponse {
        try await self.contract.v3.insightsDomains.conversations.queryJobs.get(operationId: self.operationId).body
    }

    public func delete() async throws(Twilio.Insights.Failure) -> Twilio.Insights.QueryJobStatusResponse {
        try await self.contract.v3.insightsDomains.conversations.queryJobs.delete(operationId: self.operationId).body
    }

    public func getReply() async throws(Twilio.Insights.Failure)
        -> HTTP.Reply.Message<TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Reply.GetHeaders, Twilio.Insights.QueryJobStatusResponse>
    {
        try await self.contract.v3.insightsDomains.conversations.queryJobs.get(operationId: self.operationId)
    }

    public func deleteReply() async throws(Twilio.Insights.Failure)
        -> HTTP.Reply.Message<TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Reply.DeleteHeaders, Twilio.Insights.QueryJobStatusResponse>
    {
        try await self.contract.v3.insightsDomains.conversations.queryJobs.delete(operationId: self.operationId)
    }
}
