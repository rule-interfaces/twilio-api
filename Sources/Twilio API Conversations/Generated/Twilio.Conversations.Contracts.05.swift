public import Twilio_API_Conversations_Contracts_1

extension Twilio.Conversations.Path.V1.Configuration {
    public struct Addresses: Sendable {
        package let contract: TwilioConversationsContracts.API
    }
}

extension Twilio.Conversations.Path.V1.Configuration {
    public var addresses: Twilio.Conversations.Path.V1.Configuration.Addresses { .init(contract: contract) }
}

extension Twilio.Conversations.Path.V1.Configuration.Addresses {
    public func list(
        type: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts1.V1.Configuration.Addresses.Reply.List {
        try await self.contract.v1.configuration.addresses.list(
            TwilioConversationsContracts1.V1.Configuration.Addresses.Request.ListQuery(type: type, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        type: TwilioConversationsContracts1.V1.Configuration.Addresses.Request.Create.TypeValue,
        address: String,
        friendlyName: String? = nil,
        autoCreationEnabled: Bool? = nil,
        autoCreationType: TwilioConversationsContracts1.V1.Configuration.Addresses.Request.Create.AutoCreationType? = nil,
        autoCreationConversationServiceSid: String? = nil,
        autoCreationWebhookUrl: String? = nil,
        autoCreationWebhookMethod: TwilioConversationsContracts1.V1.Configuration.Addresses.Request.Create.AutoCreationWebhookMethod? = nil,
        autoCreationWebhookFilters: [String]? = nil,
        autoCreationStudioFlowSid: String? = nil,
        autoCreationStudioRetryCount: Int64? = nil,
        addressCountry: String? = nil
    ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ConfigurationAddress {
        try await self.contract.v1.configuration.addresses.create(
            TwilioConversationsContracts1.V1.Configuration.Addresses.Request.Create(
                type: type,
                address: address,
                friendlyName: friendlyName,
                autoCreationEnabled: autoCreationEnabled,
                autoCreationType: autoCreationType,
                autoCreationConversationServiceSid: autoCreationConversationServiceSid,
                autoCreationWebhookUrl: autoCreationWebhookUrl,
                autoCreationWebhookMethod: autoCreationWebhookMethod,
                autoCreationWebhookFilters: autoCreationWebhookFilters,
                autoCreationStudioFlowSid: autoCreationStudioFlowSid,
                autoCreationStudioRetryCount: autoCreationStudioRetryCount,
                addressCountry: addressCountry
            )
        )
    }
}
