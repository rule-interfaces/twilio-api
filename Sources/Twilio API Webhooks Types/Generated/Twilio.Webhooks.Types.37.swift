public import JSON

extension Twilio.Webhooks {
    public enum AuthSetting: Hashable, Sendable, JSON.Coded {
        indirect case inlineAuth(Twilio.Webhooks.InlineAuth)
        indirect case authProfileRef(Twilio.Webhooks.AuthProfileRef)
        case other(JSON)
    }
}

extension Twilio.Webhooks.AuthSetting {
    public static var coder: Twilio.Webhooks.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["source"] == .string("INLINE") { return .inlineAuth(try Twilio.Webhooks.InlineAuth.coder.parse(json: json)) }
                if json.isObject && json["source"] == .string("REFERENCE") { return .authProfileRef(try Twilio.Webhooks.AuthProfileRef.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inlineAuth(let value): try Twilio.Webhooks.InlineAuth.coder.json(value)
                case .authProfileRef(let value): try Twilio.Webhooks.AuthProfileRef.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
