public import JSON

extension Twilio.Webhooks {
    public enum PatchRule: Hashable, Sendable, JSON.Coded {
        indirect case patchPrefixMatchRule(Twilio.Webhooks.PatchPrefixMatchRule)
        indirect case patchExactMatchRule(Twilio.Webhooks.PatchExactMatchRule)
        indirect case patchDefaultRule(Twilio.Webhooks.PatchDefaultRule)
        indirect case patchMetadataOnlyRule(Twilio.Webhooks.PatchMetadataOnlyRule)
        case other(JSON)
    }
}

extension Twilio.Webhooks.PatchRule {
    public static var coder: Twilio.Webhooks.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["matchType"] == .string("PREFIX_MATCH") { return .patchPrefixMatchRule(try Twilio.Webhooks.PatchPrefixMatchRule.coder.parse(json: json)) }
                if json.isObject && json["matchType"] == .string("EXACT_MATCH") { return .patchExactMatchRule(try Twilio.Webhooks.PatchExactMatchRule.coder.parse(json: json)) }
                if json.isObject && json["matchType"] == .string("DEFAULT") { return .patchDefaultRule(try Twilio.Webhooks.PatchDefaultRule.coder.parse(json: json)) }
                if json.isObject { return .patchMetadataOnlyRule(try Twilio.Webhooks.PatchMetadataOnlyRule.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .patchPrefixMatchRule(let value): try Twilio.Webhooks.PatchPrefixMatchRule.coder.json(value)
                case .patchExactMatchRule(let value): try Twilio.Webhooks.PatchExactMatchRule.coder.json(value)
                case .patchDefaultRule(let value): try Twilio.Webhooks.PatchDefaultRule.coder.json(value)
                case .patchMetadataOnlyRule(let value): try Twilio.Webhooks.PatchMetadataOnlyRule.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
