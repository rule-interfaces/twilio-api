public import Twilio_API_Insights_Types

extension Twilio.Insights.Path.V3.InsightsDomains.Conversations {
    public struct Metadata: Sendable {
        package let contract: TwilioInsightsContracts.API
    }
}

extension Twilio.Insights.Path.V3.InsightsDomains.Conversations {
    public var metadata: Twilio.Insights.Path.V3.InsightsDomains.Conversations.Metadata { .init(contract: contract) }
}

extension Twilio.Insights.Path.V3.InsightsDomains.Conversations.Metadata {
    public func get() async throws(Twilio.Insights.Failure) -> Twilio.Insights.InsightsMetadataResponse { try await self.contract.v3.insightsDomains.conversations.metadata.get() }
}
