public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Insights_Types

extension Twilio.Insights.Path.V3.ControlPlane.ConversationInsights {
    public struct CustomFieldMappings: Sendable {
        package let contract: TwilioInsightsContracts.API
    }
}

extension Twilio.Insights.Path.V3.ControlPlane.ConversationInsights {
    public var customFieldMappings: Twilio.Insights.Path.V3.ControlPlane.ConversationInsights.CustomFieldMappings { .init(contract: contract) }
}

extension Twilio.Insights.Path.V3.ControlPlane.ConversationInsights.CustomFieldMappings {
    public func list(pageSize: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Insights.Failure) -> Twilio.Insights.CustomFieldMappingsList {
        try await self.contract.v3.controlPlane.conversationInsights.customFieldMappings.list(
            TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Request.ListQuery(pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(name: String, entityMetadata: Twilio.Insights.EntityMetadata, description: String? = nil) async throws(Twilio.Insights.Failure) -> Twilio.Insights.CustomFieldMappingResponse {
        try await self.contract.v3.controlPlane.conversationInsights.customFieldMappings.create(
            TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Request.Create(name: name, entityMetadata: entityMetadata, description: description)
        ).body
    }

    public func createReply(
        name: String,
        entityMetadata: Twilio.Insights.EntityMetadata,
        description: String? = nil
    ) async throws(Twilio.Insights.Failure)
        -> HTTP.Reply.Message<TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Reply.CreateHeaders, Twilio.Insights.CustomFieldMappingResponse>
    {
        try await self.contract.v3.controlPlane.conversationInsights.customFieldMappings.create(
            TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Request.Create(name: name, entityMetadata: entityMetadata, description: description)
        )
    }
}
