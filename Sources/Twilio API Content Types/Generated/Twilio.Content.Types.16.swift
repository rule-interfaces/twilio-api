public import JSON
public import JSON_Macros

extension Twilio.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TwilioCatalog: Hashable, Sendable, JSON.Coded {
        public var body: String
        public var title: String?
        public var subtitle: String?
        public var id: String?
        public var items: [Twilio.Content.CatalogItem]?
        public var dynamicItems: String?

        public init(body: String, title: String? = nil, subtitle: String? = nil, id: String? = nil, items: [Twilio.Content.CatalogItem]? = nil, dynamicItems: String? = nil) {
            self.body = body
            self.title = title
            self.subtitle = subtitle
            self.id = id
            self.items = items
            self.dynamicItems = dynamicItems
        }
    }
}
