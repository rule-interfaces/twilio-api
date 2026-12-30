public import JSON
public import JSON_Macros

extension Twilio.Intelligence {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OperatorContext: Hashable, Sendable, JSON.Coded {
        public var memory: Twilio.Intelligence.OperatorContext.Memory?
        public var knowledge: Twilio.Intelligence.OperatorContext.Knowledge?

        public init(memory: Twilio.Intelligence.OperatorContext.Memory? = nil, knowledge: Twilio.Intelligence.OperatorContext.Knowledge? = nil) {
            self.memory = memory
            self.knowledge = knowledge
        }
    }
}

extension Twilio.Intelligence.OperatorContext {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Memory: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension Twilio.Intelligence.OperatorContext {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Knowledge: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}
