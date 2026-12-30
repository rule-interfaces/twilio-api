import Twilio_API_Conversations_Contracts_1
public import Twilio_API_Conversations_Types

extension Twilio.Conversations.Path.V1.Service.Configuration {
    public struct Notifications: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let chatServiceSid: String
    }
}

extension Twilio.Conversations.Path.V1.Service.Configuration {
    public var notifications: Twilio.Conversations.Path.V1.Service.Configuration.Notifications { .init(contract: contract, chatServiceSid: chatServiceSid) }
}

extension Twilio.Conversations.Path.V1.Service.Configuration.Notifications {
    public func get() async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceConfigurationServiceNotification {
        try await self.contract.v1.services.configuration.notifications.get(chatServiceSid: self.chatServiceSid)
    }

    public func update(
        logEnabled: Bool? = nil,
        newMessageEnabled: Bool? = nil,
        newMessageTemplate: String? = nil,
        newMessageSound: String? = nil,
        newMessageBadgeCountEnabled: Bool? = nil,
        addedToConversationEnabled: Bool? = nil,
        addedToConversationTemplate: String? = nil,
        addedToConversationSound: String? = nil,
        removedFromConversationEnabled: Bool? = nil,
        removedFromConversationTemplate: String? = nil,
        removedFromConversationSound: String? = nil,
        newMessageWithMediaEnabled: Bool? = nil,
        newMessageWithMediaTemplate: String? = nil
    ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceConfigurationServiceNotification {
        try await self.contract.v1.services.configuration.notifications.update(
            chatServiceSid: self.chatServiceSid,
            TwilioConversationsContracts1.V1.Services.Configuration.Notifications.Request.Update(
                logEnabled: logEnabled,
                newMessageEnabled: newMessageEnabled,
                newMessageTemplate: newMessageTemplate,
                newMessageSound: newMessageSound,
                newMessageBadgeCountEnabled: newMessageBadgeCountEnabled,
                addedToConversationEnabled: addedToConversationEnabled,
                addedToConversationTemplate: addedToConversationTemplate,
                addedToConversationSound: addedToConversationSound,
                removedFromConversationEnabled: removedFromConversationEnabled,
                removedFromConversationTemplate: removedFromConversationTemplate,
                removedFromConversationSound: removedFromConversationSound,
                newMessageWithMediaEnabled: newMessageWithMediaEnabled,
                newMessageWithMediaTemplate: newMessageWithMediaTemplate
            )
        )
    }
}
