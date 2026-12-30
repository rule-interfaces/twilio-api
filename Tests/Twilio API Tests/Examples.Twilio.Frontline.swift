import Twilio_API_Frontline

extension Examples {
    static let frontline: [String: Reading] = [
        "frontline_v1 frontline.v1.user": reading(Twilio.Frontline.User.self)
    ]
}
