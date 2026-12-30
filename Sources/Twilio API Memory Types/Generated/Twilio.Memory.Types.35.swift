import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Memory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BooleanValidationRule: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Twilio.Memory.BooleanValidationRule.RuleType

        public init() {
            self.ruleType = .boolean
        }

        private init(ruleType: Twilio.Memory.BooleanValidationRule.RuleType) {
            self.ruleType = ruleType
        }
    }
}

extension Twilio.Memory.BooleanValidationRule.RuleType {
    public var description: String { rawValue }
}

extension Twilio.Memory.BooleanValidationRule {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case boolean = "BOOLEAN"
    }
}
