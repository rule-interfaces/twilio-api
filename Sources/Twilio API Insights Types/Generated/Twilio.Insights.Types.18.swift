public import JSON
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InsightsQueryResponse: Hashable, Sendable, JSON.Coded {
        public var domain: String?
        public var items: [[String: JSON]]?
        public var meta: Twilio.Insights.PaginationMeta?

        public init(domain: String? = nil, items: [[String: JSON]]? = nil, meta: Twilio.Insights.PaginationMeta? = nil) {
            self.domain = domain
            self.items = items
            self.meta = meta
        }
    }
}
