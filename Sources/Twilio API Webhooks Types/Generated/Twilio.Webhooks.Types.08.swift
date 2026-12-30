public import JSON

extension Twilio.Webhooks {
    public enum PostAuthSetting: Hashable, Sendable, JSON.Coded {
        indirect case postInlineAuth(Twilio.Webhooks.PostInlineAuth)
        indirect case authProfileRef(Twilio.Webhooks.AuthProfileRef)
        case other(JSON)
    }
}

extension Twilio.Webhooks.PostAuthSetting {
    public static var coder: Twilio.Webhooks.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["source"] == .string("INLINE") { return .postInlineAuth(try Twilio.Webhooks.PostInlineAuth.coder.parse(json: json)) }
                if json.isObject && json["source"] == .string("REFERENCE") { return .authProfileRef(try Twilio.Webhooks.AuthProfileRef.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .postInlineAuth(let value): try Twilio.Webhooks.PostInlineAuth.coder.json(value)
                case .authProfileRef(let value): try Twilio.Webhooks.AuthProfileRef.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
