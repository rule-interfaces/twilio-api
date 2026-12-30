import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Memory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArrayValidationRule: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Twilio.Memory.ArrayValidationRule.RuleType
        @Named("minItems")
        public var minItems: Int64?
        @Named("maxItems")
        public var maxItems: Int64?

        public init(minItems: Int64? = nil, maxItems: Int64? = nil) {
            self.minItems = minItems
            self.maxItems = maxItems
            self.ruleType = .array
        }

        private init(ruleType: Twilio.Memory.ArrayValidationRule.RuleType, minItems: Int64?, maxItems: Int64?) {
            self.ruleType = ruleType
            self.minItems = minItems
            self.maxItems = maxItems
        }
    }
}

extension Twilio.Memory.ArrayValidationRule.RuleType {
    public var description: String { rawValue }
}

extension Twilio.Memory.ArrayValidationRule {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case array = "ARRAY"
    }
}
