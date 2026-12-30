import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Memory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NumberValidationRule: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Twilio.Memory.NumberValidationRule.RuleType
        public var min: Double?
        public var max: Double?

        public init(min: Double? = nil, max: Double? = nil) {
            self.min = min
            self.max = max
            self.ruleType = .number
        }

        private init(ruleType: Twilio.Memory.NumberValidationRule.RuleType, min: Double?, max: Double?) {
            self.ruleType = ruleType
            self.min = min
            self.max = max
        }
    }
}

extension Twilio.Memory.NumberValidationRule.RuleType {
    public var description: String { rawValue }
}

extension Twilio.Memory.NumberValidationRule {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case number = "NUMBER"
    }
}
