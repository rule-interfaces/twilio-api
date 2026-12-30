public import JSON
public import JSON_Macros

extension Twilio.Intelligence {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Context: Hashable, Sendable, JSON.Coded {
        public var memory: Twilio.Intelligence.Context.Memory?
        public var knowledge: Twilio.Intelligence.Context.Knowledge?

        public init(memory: Twilio.Intelligence.Context.Memory? = nil, knowledge: Twilio.Intelligence.Context.Knowledge? = nil) {
            self.memory = memory
            self.knowledge = knowledge
        }
    }
}

extension Twilio.Intelligence.Context {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Memory: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension Twilio.Intelligence.Context {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Knowledge: Hashable, Sendable, JSON.Coded {
        public var bases: [String]

        public init(bases: [String]) {
            self.bases = bases
        }
    }
}
