import Twilio_API_IP_Messaging

extension Examples {
    static let ipmessaging: [String: Reading] = [
        "ip_messaging_v1 ip_messaging.v1.service.channel": reading(Twilio.IP.Messaging.V1ServiceChannel.self),
        "ip_messaging_v1 ip_messaging.v1.credential": reading(Twilio.IP.Messaging.V1Credential.self),
        "ip_messaging_v1 ip_messaging.v1.service.channel.invite": reading(Twilio.IP.Messaging.V1ServiceChannelInvite.self),
        "ip_messaging_v1 ip_messaging.v1.service.channel.member": reading(Twilio.IP.Messaging.V1ServiceChannelMember.self),
        "ip_messaging_v1 ip_messaging.v1.service.channel.message": reading(Twilio.IP.Messaging.V1ServiceChannelMessage.self),
        "ip_messaging_v1 ip_messaging.v1.service.role": reading(Twilio.IP.Messaging.V1ServiceRole.self),
        "ip_messaging_v1 ip_messaging.v1.service": reading(Twilio.IP.Messaging.V1Service.self),
        "ip_messaging_v1 ip_messaging.v1.service.user": reading(Twilio.IP.Messaging.V1ServiceUser.self),
        "ip_messaging_v1 ip_messaging.v1.service.user.user_channel": reading(Twilio.IP.Messaging.V1ServiceUserChannel.self),
        "ip_messaging_v2 ip_messaging.v2.service.binding": reading(Twilio.IP.Messaging.V2ServiceBinding.self),
        "ip_messaging_v2 ip_messaging.v2.service.channel": reading(Twilio.IP.Messaging.V2ServiceChannel.self),
        "ip_messaging_v2 ip_messaging.v2.service.channel.channel_webhook": reading(Twilio.IP.Messaging.V2ServiceChannelWebhook.self),
        "ip_messaging_v2 ip_messaging.v2.credential": reading(Twilio.IP.Messaging.V2Credential.self),
        "ip_messaging_v2 ip_messaging.v2.service.channel.invite": reading(Twilio.IP.Messaging.V2ServiceChannelInvite.self),
        "ip_messaging_v2 ip_messaging.v2.service.channel.member": reading(Twilio.IP.Messaging.V2ServiceChannelMember.self),
        "ip_messaging_v2 ip_messaging.v2.service.channel.message": reading(Twilio.IP.Messaging.V2ServiceChannelMessage.self),
        "ip_messaging_v2 ip_messaging.v2.service.role": reading(Twilio.IP.Messaging.V2ServiceRole.self),
        "ip_messaging_v2 ip_messaging.v2.service": reading(Twilio.IP.Messaging.V2Service.self),
        "ip_messaging_v2 ip_messaging.v2.service.user": reading(Twilio.IP.Messaging.V2ServiceUser.self),
        "ip_messaging_v2 ip_messaging.v2.service.user.user_binding": reading(Twilio.IP.Messaging.V2ServiceUserBinding.self),
        "ip_messaging_v2 ip_messaging.v2.service.user.user_channel": reading(Twilio.IP.Messaging.V2ServiceUserChannel.self),
    ]
}
