public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Conversations_Contracts_2

extension Twilio.Conversations.Path.V2.ControlPlane {
    public struct Configurations: Sendable {
        package let contract: TwilioConversationsContracts.API
    }
}

extension Twilio.Conversations.Path.V2.ControlPlane {
    public var configurations: Twilio.Conversations.Path.V2.ControlPlane.Configurations { .init(contract: contract) }
}

extension Twilio.Conversations.Path.V2.ControlPlane.Configurations {
    public func list(
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        memoryStoreId: String? = nil
    ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.List {
        try await self.contract.v2.controlPlane.configurations.list(
            TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, memoryStoreId: memoryStoreId)
        )
    }

    public func create(
        displayName: String,
        description: String,
        conversationGroupingType: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Create.ConversationGroupingType,
        memoryStoreId: String,
        channelSettings: [String: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Create.ChannelSettings]? = nil,
        statusCallbacks: [TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Create.StatusCallbacks]? = nil,
        intelligenceConfigurationIds: [String]? = nil,
        memoryExtractionEnabled: Bool? = nil,
        redactionConfigurationId: String? = nil,
        conversationsV1Bridge: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Create.ConversationsV1Bridge? = nil,
        idempotencyKey: String? = nil
    ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.Create {
        try await self.contract.v2.controlPlane.configurations.create(
            TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Create(
                displayName: displayName,
                description: description,
                conversationGroupingType: conversationGroupingType,
                memoryStoreId: memoryStoreId,
                channelSettings: channelSettings,
                statusCallbacks: statusCallbacks,
                intelligenceConfigurationIds: intelligenceConfigurationIds,
                memoryExtractionEnabled: memoryExtractionEnabled,
                redactionConfigurationId: redactionConfigurationId,
                conversationsV1Bridge: conversationsV1Bridge
            )
        ).body
    }

    public func createReply(
        displayName: String,
        description: String,
        conversationGroupingType: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Create.ConversationGroupingType,
        memoryStoreId: String,
        channelSettings: [String: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Create.ChannelSettings]? = nil,
        statusCallbacks: [TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Create.StatusCallbacks]? = nil,
        intelligenceConfigurationIds: [String]? = nil,
        memoryExtractionEnabled: Bool? = nil,
        redactionConfigurationId: String? = nil,
        conversationsV1Bridge: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Create.ConversationsV1Bridge? = nil,
        idempotencyKey: String? = nil
    ) async throws(Twilio.Conversations.Failure)
        -> HTTP.Reply.Message<TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.CreateHeaders, TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.Create>
    {
        try await self.contract.v2.controlPlane.configurations.create(
            TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Create(
                displayName: displayName,
                description: description,
                conversationGroupingType: conversationGroupingType,
                memoryStoreId: memoryStoreId,
                channelSettings: channelSettings,
                statusCallbacks: statusCallbacks,
                intelligenceConfigurationIds: intelligenceConfigurationIds,
                memoryExtractionEnabled: memoryExtractionEnabled,
                redactionConfigurationId: redactionConfigurationId,
                conversationsV1Bridge: conversationsV1Bridge
            )
        )
    }
}
