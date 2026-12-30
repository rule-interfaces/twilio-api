public import JSON

extension Twilio.Webhooks {
    public enum AuthProfile: Hashable, Sendable, JSON.Coded {
        indirect case oAuth2AuthProfile(Twilio.Webhooks.OAuth2AuthProfile)
        indirect case basicAuthProfile(Twilio.Webhooks.BasicAuthProfile)
        indirect case digestAuthProfile(Twilio.Webhooks.DigestAuthProfile)
        case other(JSON)
    }
}

extension Twilio.Webhooks.AuthProfile {
    public static var coder: Twilio.Webhooks.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("OAUTH2") { return .oAuth2AuthProfile(try Twilio.Webhooks.OAuth2AuthProfile.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("BASIC") { return .basicAuthProfile(try Twilio.Webhooks.BasicAuthProfile.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("DIGEST") { return .digestAuthProfile(try Twilio.Webhooks.DigestAuthProfile.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .oAuth2AuthProfile(let value): try Twilio.Webhooks.OAuth2AuthProfile.coder.json(value)
                case .basicAuthProfile(let value): try Twilio.Webhooks.BasicAuthProfile.coder.json(value)
                case .digestAuthProfile(let value): try Twilio.Webhooks.DigestAuthProfile.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
