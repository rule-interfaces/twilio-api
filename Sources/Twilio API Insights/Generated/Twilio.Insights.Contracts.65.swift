public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_9562
public import Twilio_API_Insights_Types

extension Twilio.Insights.Path.V3.InsightsDomains.Conversations {
    public struct QueryJobs: Sendable {
        package let contract: TwilioInsightsContracts.API
    }
}

extension Twilio.Insights.Path.V3.InsightsDomains.Conversations {
    public var queryJobs: Twilio.Insights.Path.V3.InsightsDomains.Conversations.QueryJobs { .init(contract: contract) }
}

extension Twilio.Insights.Path.V3.InsightsDomains.Conversations.QueryJobs {
    public func list(
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        status: TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Request.ListQuery.Status? = nil
    ) async throws(Twilio.Insights.Failure) -> Twilio.Insights.QueryJobListResponse {
        try await self.contract.v3.insightsDomains.conversations.queryJobs.list(
            TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, status: status)
        )
    }

    public func create(
        query: Twilio.Insights.QueryDefinition,
        domain: String? = nil,
        properties: TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Request.Create.Properties? = nil,
        idempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Twilio.Insights.Failure) -> Twilio.Insights.QueryJobSubmitResponse {
        try await self.contract.v3.insightsDomains.conversations.queryJobs.create(
            TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Request.Create(query: query, domain: domain, properties: properties)
        ).body
    }

    public func createReply(
        query: Twilio.Insights.QueryDefinition,
        domain: String? = nil,
        properties: TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Request.Create.Properties? = nil,
        idempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Twilio.Insights.Failure) -> HTTP.Reply.Message<TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Reply.CreateHeaders, Twilio.Insights.QueryJobSubmitResponse> {
        try await self.contract.v3.insightsDomains.conversations.queryJobs.create(
            TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Request.Create(query: query, domain: domain, properties: properties)
        )
    }
}
