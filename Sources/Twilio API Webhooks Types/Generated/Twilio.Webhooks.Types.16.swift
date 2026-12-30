public import JSON

extension Twilio.Webhooks {
    public enum Rule: Hashable, Sendable, JSON.Coded {
        indirect case prefixMatchRule(Twilio.Webhooks.PrefixMatchRule)
        indirect case exactMatchRule(Twilio.Webhooks.ExactMatchRule)
        indirect case defaultRule(Twilio.Webhooks.DefaultRule)
        case other(JSON)
    }
}

extension Twilio.Webhooks.Rule {
    public static var coder: Twilio.Webhooks.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["matchType"] == .string("PREFIX_MATCH") { return .prefixMatchRule(try Twilio.Webhooks.PrefixMatchRule.coder.parse(json: json)) }
                if json.isObject && json["matchType"] == .string("EXACT_MATCH") { return .exactMatchRule(try Twilio.Webhooks.ExactMatchRule.coder.parse(json: json)) }
                if json.isObject && json["matchType"] == .string("DEFAULT") { return .defaultRule(try Twilio.Webhooks.DefaultRule.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .prefixMatchRule(let value): try Twilio.Webhooks.PrefixMatchRule.coder.json(value)
                case .exactMatchRule(let value): try Twilio.Webhooks.ExactMatchRule.coder.json(value)
                case .defaultRule(let value): try Twilio.Webhooks.DefaultRule.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
