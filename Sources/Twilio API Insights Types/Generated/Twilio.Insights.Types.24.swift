public import JSON
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFieldMappingsList: Hashable, Sendable, JSON.Coded {
        public var items: [Twilio.Insights.CustomFieldMappingResponse]
        public var meta: Twilio.Insights.PaginationMeta

        public init(items: [Twilio.Insights.CustomFieldMappingResponse], meta: Twilio.Insights.PaginationMeta) {
            self.items = items
            self.meta = meta
        }
    }
}
