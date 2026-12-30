public import Twilio_API_Conversations_Contracts_1

extension Twilio.Conversations.Path.V1.Configuration {
    public struct Address: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let sid: String
    }
}

extension Twilio.Conversations.Path.V1.Configuration {
    public func address(_ sid: String) -> Twilio.Conversations.Path.V1.Configuration.Address { .init(contract: contract, sid: sid) }
}

extension Twilio.Conversations.Path.V1.Configuration.Address {
    public func get() async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ConfigurationAddress { try await self.contract.v1.configuration.addresses.get(sid: self.sid) }

    public func update(
        friendlyName: String? = nil,
        autoCreationEnabled: Bool? = nil,
        autoCreationType: TwilioConversationsContracts1.V1.Configuration.Addresses.Request.Update.AutoCreationType? = nil,
        autoCreationConversationServiceSid: String? = nil,
        autoCreationWebhookUrl: String? = nil,
        autoCreationWebhookMethod: TwilioConversationsContracts1.V1.Configuration.Addresses.Request.Update.AutoCreationWebhookMethod? = nil,
        autoCreationWebhookFilters: [String]? = nil,
        autoCreationStudioFlowSid: String? = nil,
        autoCreationStudioRetryCount: Int64? = nil
    ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ConfigurationAddress {
        try await self.contract.v1.configuration.addresses.update(
            sid: self.sid,
            TwilioConversationsContracts1.V1.Configuration.Addresses.Request.Update(
                friendlyName: friendlyName,
                autoCreationEnabled: autoCreationEnabled,
                autoCreationType: autoCreationType,
                autoCreationConversationServiceSid: autoCreationConversationServiceSid,
                autoCreationWebhookUrl: autoCreationWebhookUrl,
                autoCreationWebhookMethod: autoCreationWebhookMethod,
                autoCreationWebhookFilters: autoCreationWebhookFilters,
                autoCreationStudioFlowSid: autoCreationStudioFlowSid,
                autoCreationStudioRetryCount: autoCreationStudioRetryCount
            )
        )
    }

    public func delete() async throws(Twilio.Conversations.Failure) { try await self.contract.v1.configuration.addresses.delete(sid: self.sid) }
}
