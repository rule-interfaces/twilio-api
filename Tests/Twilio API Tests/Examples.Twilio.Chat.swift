import Twilio_API_Chat

extension Examples {
    static let chat: [String: Reading] = [
        "chat_v1 chat.v1.service.channel": reading(Twilio.Chat.V1ServiceChannel.self),
        "chat_v1 chat.v1.credential": reading(Twilio.Chat.V1Credential.self),
        "chat_v1 chat.v1.service.channel.invite": reading(Twilio.Chat.V1ServiceChannelInvite.self),
        "chat_v1 chat.v1.service.channel.member": reading(Twilio.Chat.V1ServiceChannelMember.self),
        "chat_v1 chat.v1.service.channel.message": reading(Twilio.Chat.V1ServiceChannelMessage.self),
        "chat_v1 chat.v1.service.role": reading(Twilio.Chat.V1ServiceRole.self),
        "chat_v1 chat.v1.service": reading(Twilio.Chat.V1Service.self),
        "chat_v1 chat.v1.service.user": reading(Twilio.Chat.V1ServiceUser.self),
        "chat_v1 chat.v1.service.user.user_channel": reading(Twilio.Chat.V1ServiceUserChannel.self),
        "chat_v2 chat.v2.service.binding": reading(Twilio.Chat.V2ServiceBinding.self),
        "chat_v2 chat.v2.service.channel": reading(Twilio.Chat.V2ServiceChannel.self),
        "chat_v2 chat.v2.service.channel.channel_webhook": reading(Twilio.Chat.V2ServiceChannelWebhook.self),
        "chat_v2 chat.v2.credential": reading(Twilio.Chat.V2Credential.self),
        "chat_v2 chat.v2.service.channel.invite": reading(Twilio.Chat.V2ServiceChannelInvite.self),
        "chat_v2 chat.v2.service.channel.member": reading(Twilio.Chat.V2ServiceChannelMember.self),
        "chat_v2 chat.v2.service.channel.message": reading(Twilio.Chat.V2ServiceChannelMessage.self),
        "chat_v2 chat.v2.service.role": reading(Twilio.Chat.V2ServiceRole.self),
        "chat_v2 chat.v2.service": reading(Twilio.Chat.V2Service.self),
        "chat_v2 chat.v2.service.user": reading(Twilio.Chat.V2ServiceUser.self),
        "chat_v2 chat.v2.service.user.user_binding": reading(Twilio.Chat.V2ServiceUserBinding.self),
        "chat_v2 chat.v2.service.user.user_channel": reading(Twilio.Chat.V2ServiceUserChannel.self),
        "chat_v3 chat.v3.channel": reading(Twilio.Chat.V3Channel.self),
    ]
}
