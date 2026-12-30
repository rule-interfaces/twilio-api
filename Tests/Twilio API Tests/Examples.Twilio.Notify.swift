import Twilio_API_Notify

extension Examples {
    static let notify: [String: Reading] = [
        "notify_v1 notify.v1.service.binding": reading(Twilio.Notify.ServiceBinding.self),
        "notify_v1 notify.v1.credential": reading(Twilio.Notify.Credential.self),
        "notify_v1 notify.v1.service.notification": reading(Twilio.Notify.ServiceNotification.self),
        "notify_v1 notify.v1.service": reading(Twilio.Notify.Service.self),
    ]
}
