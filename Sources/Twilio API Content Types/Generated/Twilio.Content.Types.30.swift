public import JSON
public import JSON_Macros

extension Twilio.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowsPage: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var title: String
        public var layout: [Twilio.Content.FlowsPageComponent]
        public var nextPageId: String?
        public var subtitle: String?

        public init(id: String, title: String, layout: [Twilio.Content.FlowsPageComponent], nextPageId: String? = nil, subtitle: String? = nil) {
            self.id = id
            self.title = title
            self.layout = layout
            self.nextPageId = nextPageId
            self.subtitle = subtitle
        }
    }
}
