import Twilio_API_Lookups

extension Examples {
    static let lookups: [String: Reading] = [
        "lookups_v1 lookups.v1.phone_number": reading(Twilio.Lookups.PhoneNumber.self),
        "lookups_v2 LookupResponse": reading(Twilio.Lookups.LookupResponse.self),
        "lookups_v2 OverridesResponse": reading(Twilio.Lookups.OverridesResponse.self),
    ]
}
