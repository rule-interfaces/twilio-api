public import JSON
public import JSON_Macros

extension Twilio.Knowledge {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KnowledgeErrorInstance: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var code: Int64
        public var instance: String
        public var detail: String?

        public init(type: String, code: Int64, instance: String, detail: String? = nil) {
            self.type = type
            self.code = code
            self.instance = instance
            self.detail = detail
        }
    }
}
