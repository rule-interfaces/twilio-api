import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Knowledge {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KnowledgeBaseList: Hashable, Sendable, JSON.Coded {
        @Named("knowledgeBases")
        public var knowledgeBases: [Twilio.Knowledge.KnowledgeBase]?
        public var meta: Twilio.Knowledge.Meta?

        public init(knowledgeBases: [Twilio.Knowledge.KnowledgeBase]? = nil, meta: Twilio.Knowledge.Meta? = nil) {
            self.knowledgeBases = knowledgeBases
            self.meta = meta
        }
    }
}
