public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Conversations_Contracts_2

extension Twilio.Conversations.Path.V2.ControlPlane {
    public struct Configuration: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let id: String
    }
}

extension Twilio.Conversations.Path.V2.ControlPlane {
    public func configuration(_ id: String) -> Twilio.Conversations.Path.V2.ControlPlane.Configuration { .init(contract: contract, id: id) }
}

extension Twilio.Conversations.Path.V2.ControlPlane.Configuration {
    public func get() async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.Get {
        try await self.contract.v2.controlPlane.configurations.get(id: self.id)
    }

    public func update(
        description: String,
        conversationGroupingType: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Update.ConversationGroupingType,
        memoryStoreId: String,
        channelSettings: [String: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Update.ChannelSettings],
        displayName: String? = nil,
        statusCallbacks: [TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Update.StatusCallbacks]? = nil,
        intelligenceConfigurationIds: [String]? = nil,
        memoryExtractionEnabled: Bool? = nil,
        redactionConfigurationId: String? = nil,
        conversationsV1Bridge: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Update.ConversationsV1Bridge? = nil,
        idempotencyKey: String? = nil
    ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.Update {
        try await self.contract.v2.controlPlane.configurations.update(
            id: self.id,
            TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Update(
                description: description,
                conversationGroupingType: conversationGroupingType,
                memoryStoreId: memoryStoreId,
                channelSettings: channelSettings,
                displayName: displayName,
                statusCallbacks: statusCallbacks,
                intelligenceConfigurationIds: intelligenceConfigurationIds,
                memoryExtractionEnabled: memoryExtractionEnabled,
                redactionConfigurationId: redactionConfigurationId,
                conversationsV1Bridge: conversationsV1Bridge
            )
        ).body
    }

    public func patch(
        displayName: String? = nil,
        description: String? = nil,
        conversationGroupingType: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Patch.ConversationGroupingType? = nil,
        memoryStoreId: String? = nil,
        channelSettings: [String: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Patch.ChannelSettings?]? = nil,
        statusCallbacks: [TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Patch.StatusCallbacks]? = nil,
        intelligenceConfigurationIds: [String]? = nil,
        memoryExtractionEnabled: Bool? = nil,
        redactionConfigurationId: String? = nil,
        conversationsV1Bridge: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Patch.ConversationsV1Bridge? = nil,
        idempotencyKey: String? = nil
    ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.Patch {
        try await self.contract.v2.controlPlane.configurations.patch(
            id: self.id,
            TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.PatchHeaders(idempotencyKey: idempotencyKey),
            TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Patch(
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

    public func delete(idempotencyKey: String? = nil) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.Delete {
        try await self.contract.v2.controlPlane.configurations.delete(
            id: self.id,
            TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.DeleteHeaders(idempotencyKey: idempotencyKey)
        ).body
    }

    public func updateReply(
        description: String,
        conversationGroupingType: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Update.ConversationGroupingType,
        memoryStoreId: String,
        channelSettings: [String: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Update.ChannelSettings],
        displayName: String? = nil,
        statusCallbacks: [TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Update.StatusCallbacks]? = nil,
        intelligenceConfigurationIds: [String]? = nil,
        memoryExtractionEnabled: Bool? = nil,
        redactionConfigurationId: String? = nil,
        conversationsV1Bridge: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Update.ConversationsV1Bridge? = nil,
        idempotencyKey: String? = nil
    ) async throws(Twilio.Conversations.Failure)
        -> HTTP.Reply.Message<TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.UpdateHeaders, TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.Update>
    {
        try await self.contract.v2.controlPlane.configurations.update(
            id: self.id,
            TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Update(
                description: description,
                conversationGroupingType: conversationGroupingType,
                memoryStoreId: memoryStoreId,
                channelSettings: channelSettings,
                displayName: displayName,
                statusCallbacks: statusCallbacks,
                intelligenceConfigurationIds: intelligenceConfigurationIds,
                memoryExtractionEnabled: memoryExtractionEnabled,
                redactionConfigurationId: redactionConfigurationId,
                conversationsV1Bridge: conversationsV1Bridge
            )
        )
    }

    public func patchReply(
        displayName: String? = nil,
        description: String? = nil,
        conversationGroupingType: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Patch.ConversationGroupingType? = nil,
        memoryStoreId: String? = nil,
        channelSettings: [String: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Patch.ChannelSettings?]? = nil,
        statusCallbacks: [TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Patch.StatusCallbacks]? = nil,
        intelligenceConfigurationIds: [String]? = nil,
        memoryExtractionEnabled: Bool? = nil,
        redactionConfigurationId: String? = nil,
        conversationsV1Bridge: TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Patch.ConversationsV1Bridge? = nil,
        idempotencyKey: String? = nil
    ) async throws(Twilio.Conversations.Failure)
        -> HTTP.Reply.Message<TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.PatchHeaders, TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.Patch>
    {
        try await self.contract.v2.controlPlane.configurations.patch(
            id: self.id,
            TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.PatchHeaders(idempotencyKey: idempotencyKey),
            TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.Patch(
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

    public func deleteReply(
        idempotencyKey: String? = nil
    ) async throws(Twilio.Conversations.Failure)
        -> HTTP.Reply.Message<TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.DeleteHeaders, TwilioConversationsContracts2.V2.ControlPlane.Configurations.Reply.Delete>
    {
        try await self.contract.v2.controlPlane.configurations.delete(id: self.id, TwilioConversationsContracts2.V2.ControlPlane.Configurations.Request.DeleteHeaders(idempotencyKey: idempotencyKey))
    }
}
