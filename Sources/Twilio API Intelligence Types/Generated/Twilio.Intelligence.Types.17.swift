public import JSON
public import JSON_Macros

extension Twilio.Intelligence {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RuleUpdateRequestPayload: Hashable, Sendable, JSON.Coded {
        public var operators: [Twilio.Intelligence.V3Operator]
        public var actions: [Twilio.Intelligence.Action]
        public var id: String?
        public var triggers: [Twilio.Intelligence.Trigger]?
        public var context: Twilio.Intelligence.Context?

        public init(
            operators: [Twilio.Intelligence.V3Operator],
            actions: [Twilio.Intelligence.Action],
            id: String? = nil,
            triggers: [Twilio.Intelligence.Trigger]? = nil,
            context: Twilio.Intelligence.Context? = nil
        ) {
            self.operators = operators
            self.actions = actions
            self.id = id
            self.triggers = triggers
            self.context = context
        }
    }
}
