import Twilio_API_Pricing

extension Examples {
    static let pricing: [String: Reading] = [
        "pricing_v1 pricing.v1.messaging.messaging_country": reading(Twilio.Pricing.V1MessagingCountry.self),
        "pricing_v1 pricing.v1.messaging.messaging_country-instance": reading(Twilio.Pricing.V1MessagingCountryInstance.self),
        "pricing_v1 pricing.v1.phone_number.phone_number_country": reading(Twilio.Pricing.V1PhoneNumberCountry.self),
        "pricing_v1 pricing.v1.phone_number.phone_number_country-instance": reading(Twilio.Pricing.V1PhoneNumberCountryInstance.self),
        "pricing_v1 pricing.v1.voice.voice_country": reading(Twilio.Pricing.V1VoiceCountry.self),
        "pricing_v1 pricing.v1.voice.voice_country-instance": reading(Twilio.Pricing.V1VoiceCountryInstance.self),
        "pricing_v1 pricing.v1.voice.voice_number": reading(Twilio.Pricing.V1VoiceNumber.self),
        "pricing_v2 pricing.v2.trunking_country": reading(Twilio.Pricing.V2TrunkingCountry.self),
        "pricing_v2 pricing.v2.trunking_country-instance": reading(Twilio.Pricing.V2TrunkingCountryInstance.self),
        "pricing_v2 pricing.v2.trunking_number": reading(Twilio.Pricing.V2TrunkingNumber.self),
        "pricing_v2 pricing.v2.voice.voice_country": reading(Twilio.Pricing.V2VoiceCountry.self),
        "pricing_v2 pricing.v2.voice.voice_country-instance": reading(Twilio.Pricing.V2VoiceCountryInstance.self),
        "pricing_v2 pricing.v2.voice.voice_number": reading(Twilio.Pricing.V2VoiceNumber.self),
    ]
}
