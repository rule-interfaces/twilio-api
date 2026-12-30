import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Memory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StringValidationRule: Hashable, Sendable, JSON.Coded {
        @Named("ruleType")
        public let ruleType: Twilio.Memory.StringValidationRule.RuleType
        public var pattern: String?
        @Named("minLength")
        public var minLength: Int64?
        @Named("maxLength")
        public var maxLength: Int64?

        public init(pattern: String? = nil, minLength: Int64? = nil, maxLength: Int64? = nil) {
            self.pattern = pattern
            self.minLength = minLength
            self.maxLength = maxLength
            self.ruleType = .string
        }

        private init(ruleType: Twilio.Memory.StringValidationRule.RuleType, pattern: String?, minLength: Int64?, maxLength: Int64?) {
            self.ruleType = ruleType
            self.pattern = pattern
            self.minLength = minLength
            self.maxLength = maxLength
        }
    }
}

extension Twilio.Memory.StringValidationRule.RuleType {
    public var description: String { rawValue }
}

extension Twilio.Memory.StringValidationRule {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case string = "STRING"
    }
}
