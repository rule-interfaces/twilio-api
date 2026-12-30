public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Insights_Types

extension Twilio.Insights.Path.V3.ControlPlane.ConversationInsights {
    public struct CustomFieldMapping: Sendable {
        package let contract: TwilioInsightsContracts.API
        package let mappingId: String
    }
}

extension Twilio.Insights.Path.V3.ControlPlane.ConversationInsights {
    public func customFieldMapping(_ mappingId: String) -> Twilio.Insights.Path.V3.ControlPlane.ConversationInsights.CustomFieldMapping { .init(contract: contract, mappingId: mappingId) }
}

extension Twilio.Insights.Path.V3.ControlPlane.ConversationInsights.CustomFieldMapping {
    public func get() async throws(Twilio.Insights.Failure) -> Twilio.Insights.CustomFieldMappingResponse {
        try await self.contract.v3.controlPlane.conversationInsights.customFieldMappings.get(mappingId: self.mappingId).body
    }

    public func update(entityMetadata: Twilio.Insights.EntityMetadataUpdate? = nil, ifMatch: String? = nil) async throws(Twilio.Insights.Failure) -> Twilio.Insights.CustomFieldMappingResponse {
        try await self.contract.v3.controlPlane.conversationInsights.customFieldMappings.update(
            mappingId: self.mappingId,
            TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Request.UpdateHeaders(ifMatch: ifMatch),
            TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Request.Update(entityMetadata: entityMetadata)
        ).body
    }

    public func getReply() async throws(Twilio.Insights.Failure)
        -> HTTP.Reply.Message<TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Reply.GetHeaders, Twilio.Insights.CustomFieldMappingResponse>
    {
        try await self.contract.v3.controlPlane.conversationInsights.customFieldMappings.get(mappingId: self.mappingId)
    }

    public func updateReply(
        entityMetadata: Twilio.Insights.EntityMetadataUpdate? = nil,
        ifMatch: String? = nil
    ) async throws(Twilio.Insights.Failure)
        -> HTTP.Reply.Message<TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Reply.UpdateHeaders, Twilio.Insights.CustomFieldMappingResponse>
    {
        try await self.contract.v3.controlPlane.conversationInsights.customFieldMappings.update(
            mappingId: self.mappingId,
            TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Request.UpdateHeaders(ifMatch: ifMatch),
            TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Request.Update(entityMetadata: entityMetadata)
        )
    }
}
