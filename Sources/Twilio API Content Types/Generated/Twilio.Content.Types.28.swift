public import JSON
public import JSON_Macros

extension Twilio.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogItem: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var sectionTitle: String?
        public var name: String?
        public var mediaUrl: String?
        public var price: Double?
        public var description: String?

        public init(id: String? = nil, sectionTitle: String? = nil, name: String? = nil, mediaUrl: String? = nil, price: Double? = nil, description: String? = nil) {
            self.id = id
            self.sectionTitle = sectionTitle
            self.name = name
            self.mediaUrl = mediaUrl
            self.price = price
            self.description = description
        }
    }
}
