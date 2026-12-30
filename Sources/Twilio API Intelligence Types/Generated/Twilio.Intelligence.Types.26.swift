public import JSON
public import JSON_Macros

extension Twilio.Intelligence {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RuleOverride: Hashable, Sendable, JSON.Coded {
        public var operators: [Twilio.Intelligence.OperatorOverride]

        public init(operators: [Twilio.Intelligence.OperatorOverride]) {
            self.operators = operators
        }
    }
}
