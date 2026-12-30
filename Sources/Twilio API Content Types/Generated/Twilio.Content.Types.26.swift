public import JSON
public import JSON_Macros

extension Twilio.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuickReplyAction: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var type: String?
        public var id: String?

        public init(title: String, type: String? = nil, id: String? = nil) {
            self.title = title
            self.type = type
            self.id = id
        }
    }
}
