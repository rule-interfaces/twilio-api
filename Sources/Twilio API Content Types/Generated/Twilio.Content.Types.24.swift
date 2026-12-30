public import JSON
public import JSON_Macros

extension Twilio.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var item: String
        public var description: String?

        public init(id: String, item: String, description: String? = nil) {
            self.id = id
            self.item = item
            self.description = description
        }
    }
}
