public import JSON
public import JSON_Macros

extension Twilio.Knowledge {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KnowledgeErrorGroup: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var instances: [Twilio.Knowledge.KnowledgeErrorInstance]

        public init(title: String, instances: [Twilio.Knowledge.KnowledgeErrorInstance]) {
            self.title = title
            self.instances = instances
        }
    }
}
