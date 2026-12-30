public import JSON

extension Twilio.Webhooks {
    public enum PostAuthProfile: Hashable, Sendable, JSON.Coded {
        indirect case postOAuth2AuthProfile(Twilio.Webhooks.PostOAuth2AuthProfile)
        indirect case postBasicAuthProfile(Twilio.Webhooks.PostBasicAuthProfile)
        indirect case postDigestAuthProfile(Twilio.Webhooks.PostDigestAuthProfile)
        case other(JSON)
    }
}

extension Twilio.Webhooks.PostAuthProfile {
    public static var coder: Twilio.Webhooks.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("OAUTH2") { return .postOAuth2AuthProfile(try Twilio.Webhooks.PostOAuth2AuthProfile.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("BASIC") { return .postBasicAuthProfile(try Twilio.Webhooks.PostBasicAuthProfile.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("DIGEST") { return .postDigestAuthProfile(try Twilio.Webhooks.PostDigestAuthProfile.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .postOAuth2AuthProfile(let value): try Twilio.Webhooks.PostOAuth2AuthProfile.coder.json(value)
                case .postBasicAuthProfile(let value): try Twilio.Webhooks.PostBasicAuthProfile.coder.json(value)
                case .postDigestAuthProfile(let value): try Twilio.Webhooks.PostDigestAuthProfile.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
