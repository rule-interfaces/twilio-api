public import JSON
public import JSON_Macros

extension Twilio.Intelligence {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rule: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var operators: [Twilio.Intelligence.V3Operator]
        public var triggers: [Twilio.Intelligence.Trigger]
        public var actions: [Twilio.Intelligence.Action]
        public var context: Twilio.Intelligence.Context?

        public init(
            id: String,
            operators: [Twilio.Intelligence.V3Operator],
            triggers: [Twilio.Intelligence.Trigger],
            actions: [Twilio.Intelligence.Action],
            context: Twilio.Intelligence.Context? = nil
        ) {
            self.id = id
            self.operators = operators
            self.triggers = triggers
            self.actions = actions
            self.context = context
        }
    }
}
