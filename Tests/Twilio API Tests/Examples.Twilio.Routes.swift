import Twilio_API_Routes

extension Examples {
    static let routes: [String: Reading] = [
        "routes_v2 routes.v2.phone_number": reading(Twilio.Routes.V2PhoneNumber.self),
        "routes_v2 routes.v2.sip_domain": reading(Twilio.Routes.V2SipDomain.self),
        "routes_v2 routes.v2.trunks": reading(Twilio.Routes.V2Trunks.self),
        "routes_v3 routes.v3.phone_number": reading(Twilio.Routes.V3PhoneNumber.self),
        "routes_v3 routes.v3.short_code": reading(Twilio.Routes.V3ShortCode.self),
    ]
}
