import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Intelligence {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResolvedContext: Hashable, Sendable, JSON.Coded {
        public var memory: Twilio.Intelligence.ResolvedContext.Memory?
        public var knowledge: Twilio.Intelligence.ResolvedContext.Knowledge?

        public init(memory: Twilio.Intelligence.ResolvedContext.Memory? = nil, knowledge: Twilio.Intelligence.ResolvedContext.Knowledge? = nil) {
            self.memory = memory
            self.knowledge = knowledge
        }
    }
}

extension Twilio.Intelligence.ResolvedContext.Knowledge {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sources: Hashable, Sendable, JSON.Coded {
        @Named("baseId")
        public var baseId: String
        @Named("sourceId")
        public var sourceId: String

        public init(baseId: String, sourceId: String) {
            self.baseId = baseId
            self.sourceId = sourceId
        }
    }
}

extension Twilio.Intelligence.ResolvedContext {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Memory: Hashable, Sendable, JSON.Coded {
        @Named("profileId")
        public var profileId: String
        @Named("memoryStoreId")
        public var memoryStoreId: String

        public init(profileId: String, memoryStoreId: String) {
            self.profileId = profileId
            self.memoryStoreId = memoryStoreId
        }
    }
}

extension Twilio.Intelligence.ResolvedContext {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Knowledge: Hashable, Sendable, JSON.Coded {
        public var sources: [Twilio.Intelligence.ResolvedContext.Knowledge.Sources]

        public init(sources: [Twilio.Intelligence.ResolvedContext.Knowledge.Sources]) {
            self.sources = sources
        }
    }
}
