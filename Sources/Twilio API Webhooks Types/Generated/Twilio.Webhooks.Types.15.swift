public import JSON
public import JSON_Macros

extension Twilio.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RuleOperationResponse: Hashable, Sendable, JSON.Coded {
        public var operation: Twilio.Webhooks.Operation
        public var rule: Twilio.Webhooks.Rule?

        public init(operation: Twilio.Webhooks.Operation, rule: Twilio.Webhooks.Rule? = nil) {
            self.operation = operation
            self.rule = rule
        }
    }
}
