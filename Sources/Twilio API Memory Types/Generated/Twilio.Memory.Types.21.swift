public import JSON

extension Twilio.Memory {
    public enum ValidationRule: Hashable, Sendable, JSON.Coded {
        indirect case stringValidationRule(Twilio.Memory.StringValidationRule)
        indirect case numberValidationRule(Twilio.Memory.NumberValidationRule)
        indirect case booleanValidationRule(Twilio.Memory.BooleanValidationRule)
        indirect case arrayValidationRule(Twilio.Memory.ArrayValidationRule)
        case other(JSON)
    }
}

extension Twilio.Memory.ValidationRule {
    public static var coder: Twilio.Memory.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["ruleType"] == .string("STRING") { return .stringValidationRule(try Twilio.Memory.StringValidationRule.coder.parse(json: json)) }
                if json.isObject && json["ruleType"] == .string("NUMBER") { return .numberValidationRule(try Twilio.Memory.NumberValidationRule.coder.parse(json: json)) }
                if json.isObject && json["ruleType"] == .string("BOOLEAN") { return .booleanValidationRule(try Twilio.Memory.BooleanValidationRule.coder.parse(json: json)) }
                if json.isObject && json["ruleType"] == .string("ARRAY") { return .arrayValidationRule(try Twilio.Memory.ArrayValidationRule.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .stringValidationRule(let value): try Twilio.Memory.StringValidationRule.coder.json(value)
                case .numberValidationRule(let value): try Twilio.Memory.NumberValidationRule.coder.json(value)
                case .booleanValidationRule(let value): try Twilio.Memory.BooleanValidationRule.coder.json(value)
                case .arrayValidationRule(let value): try Twilio.Memory.ArrayValidationRule.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
