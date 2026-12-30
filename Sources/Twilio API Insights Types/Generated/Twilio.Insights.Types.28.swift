public import JSON
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFieldCapacity: Hashable, Sendable, JSON.Coded {
        public var measure: Twilio.Insights.CategoryCapacity?

        public init(measure: Twilio.Insights.CategoryCapacity? = nil) {
            self.measure = measure
        }
    }
}
