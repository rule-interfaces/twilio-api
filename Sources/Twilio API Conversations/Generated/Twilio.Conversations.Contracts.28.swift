import Twilio_API_Conversations_Contracts_1
public import Twilio_API_Conversations_Types

extension Twilio.Conversations.Path.V1.Service {
    public struct Configuration: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let chatServiceSid: String
    }
}

extension Twilio.Conversations.Path.V1.Service {
    public var configuration: Twilio.Conversations.Path.V1.Service.Configuration { .init(contract: contract, chatServiceSid: chatServiceSid) }
}

extension Twilio.Conversations.Path.V1.Service.Configuration {
    public func get() async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceConfiguration {
        try await self.contract.v1.services.configuration.get(chatServiceSid: self.chatServiceSid)
    }

    public func update(
        defaultConversationCreatorRoleSid: String? = nil,
        defaultConversationRoleSid: String? = nil,
        defaultChatServiceRoleSid: String? = nil,
        reachabilityEnabled: Bool? = nil
    ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceConfiguration {
        try await self.contract.v1.services.configuration.update(
            chatServiceSid: self.chatServiceSid,
            TwilioConversationsContracts1.V1.Services.Configuration.Request.Update(
                defaultConversationCreatorRoleSid: defaultConversationCreatorRoleSid,
                defaultConversationRoleSid: defaultConversationRoleSid,
                defaultChatServiceRoleSid: defaultChatServiceRoleSid,
                reachabilityEnabled: reachabilityEnabled
            )
        )
    }
}
