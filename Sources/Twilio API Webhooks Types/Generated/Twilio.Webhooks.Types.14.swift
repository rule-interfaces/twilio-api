public import JSON

extension Twilio.Webhooks {
    public enum PostRule: Hashable, Sendable, JSON.Coded {
        indirect case postPrefixMatchRule(Twilio.Webhooks.PostPrefixMatchRule)
        indirect case postExactMatchRule(Twilio.Webhooks.PostExactMatchRule)
        indirect case postDefaultRule(Twilio.Webhooks.PostDefaultRule)
        case other(JSON)
    }
}

extension Twilio.Webhooks.PostRule {
    public static var coder: Twilio.Webhooks.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["matchType"] == .string("PREFIX_MATCH") { return .postPrefixMatchRule(try Twilio.Webhooks.PostPrefixMatchRule.coder.parse(json: json)) }
                if json.isObject && json["matchType"] == .string("EXACT_MATCH") { return .postExactMatchRule(try Twilio.Webhooks.PostExactMatchRule.coder.parse(json: json)) }
                if json.isObject && json["matchType"] == .string("DEFAULT") { return .postDefaultRule(try Twilio.Webhooks.PostDefaultRule.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .postPrefixMatchRule(let value): try Twilio.Webhooks.PostPrefixMatchRule.coder.json(value)
                case .postExactMatchRule(let value): try Twilio.Webhooks.PostExactMatchRule.coder.json(value)
                case .postDefaultRule(let value): try Twilio.Webhooks.PostDefaultRule.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
