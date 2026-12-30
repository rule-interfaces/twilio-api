import Twilio_API_Conversations

extension Examples {
    static let conversations: [String: Reading] = [
        "conversations_v1 conversations.v1.configuration": reading(Twilio.Conversations.V1Configuration.self),
        "conversations_v1 conversations.v1.configuration_address": reading(Twilio.Conversations.V1ConfigurationAddress.self),
        "conversations_v1 conversations.v1.configuration.configuration_webhook": reading(Twilio.Conversations.V1ConfigurationWebhook.self),
        "conversations_v1 conversations.v1.conversation": reading(Twilio.Conversations.V1Conversation.self),
        "conversations_v1 conversations.v1.conversation.conversation_message": reading(Twilio.Conversations.V1ConversationMessage.self),
        "conversations_v1 conversations.v1.conversation.conversation_message.conversation_message_receipt": reading(Twilio.Conversations.V1ConversationMessageReceipt.self),
        "conversations_v1 conversations.v1.conversation.conversation_participant": reading(Twilio.Conversations.V1ConversationParticipant.self),
        "conversations_v1 conversations.v1.conversation.conversation_scoped_webhook": reading(Twilio.Conversations.V1ConversationScopedWebhook.self),
        "conversations_v1 conversations.v1.conversation_with_participants": reading(Twilio.Conversations.V1ConversationWithParticipants.self),
        "conversations_v1 conversations.v1.credential": reading(Twilio.Conversations.V1Credential.self),
        "conversations_v1 conversations.v1.participant_conversation": reading(Twilio.Conversations.V1ParticipantConversation.self),
        "conversations_v1 conversations.v1.role": reading(Twilio.Conversations.V1Role.self),
        "conversations_v1 conversations.v1.service": reading(Twilio.Conversations.V1Service.self),
        "conversations_v1 conversations.v1.service.service_binding": reading(Twilio.Conversations.V1ServiceBinding.self),
        "conversations_v1 conversations.v1.service.service_configuration": reading(Twilio.Conversations.V1ServiceConfiguration.self),
        "conversations_v1 conversations.v1.service.service_conversation": reading(Twilio.Conversations.V1ServiceConversation.self),
        "conversations_v1 conversations.v1.service.service_conversation.service_conversation_message": reading(Twilio.Conversations.V1ServiceConversationMessage.self),
        "conversations_v1 conversations.v1.service.service_conversation.service_conversation_message.service_conversation_message_receipt": reading(
            Twilio.Conversations.V1ServiceConversationMessageReceipt.self
        ),
        "conversations_v1 conversations.v1.service.service_conversation.service_conversation_participant": reading(Twilio.Conversations.V1ServiceConversationParticipant.self),
        "conversations_v1 conversations.v1.service.service_conversation.service_conversation_scoped_webhook": reading(Twilio.Conversations.V1ServiceConversationScopedWebhook.self),
        "conversations_v1 conversations.v1.service.service_conversation_with_participants": reading(Twilio.Conversations.V1ServiceConversationWithParticipants.self),
        "conversations_v1 conversations.v1.service.service_configuration.service_notification": reading(Twilio.Conversations.V1ServiceConfigurationServiceNotification.self),
        "conversations_v1 conversations.v1.service.service_participant_conversation": reading(Twilio.Conversations.V1ServiceParticipantConversation.self),
        "conversations_v1 conversations.v1.service.service_role": reading(Twilio.Conversations.V1ServiceRole.self),
        "conversations_v1 conversations.v1.service.service_user": reading(Twilio.Conversations.V1ServiceUser.self),
        "conversations_v1 conversations.v1.service.service_user.service_user_conversation": reading(Twilio.Conversations.V1ServiceUserConversation.self),
        "conversations_v1 conversations.v1.service.service_configuration.service_webhook_configuration": reading(Twilio.Conversations.V1ServiceConfigurationServiceWebhookConfiguration.self),
        "conversations_v1 conversations.v1.user": reading(Twilio.Conversations.V1User.self),
        "conversations_v1 conversations.v1.user.user_conversation": reading(Twilio.Conversations.V1UserConversation.self),
    ]
}
