import Twilio_API_Proxy

extension Examples {
    static let proxy: [String: Reading] = [
        "proxy_v1 proxy.v1.service.session.interaction": reading(Twilio.Proxy.ServiceSessionInteraction.self),
        "proxy_v1 proxy.v1.service.session.participant.message_interaction": reading(Twilio.Proxy.ServiceSessionParticipantMessageInteraction.self),
        "proxy_v1 proxy.v1.service.session.participant": reading(Twilio.Proxy.ServiceSessionParticipant.self),
        "proxy_v1 proxy.v1.service.phone_number": reading(Twilio.Proxy.ServicePhoneNumber.self),
        "proxy_v1 proxy.v1.service": reading(Twilio.Proxy.Service.self),
        "proxy_v1 proxy.v1.service.session": reading(Twilio.Proxy.ServiceSession.self),
    ]
}
