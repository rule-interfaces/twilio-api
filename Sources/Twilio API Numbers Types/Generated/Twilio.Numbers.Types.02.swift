public import JSON
public import JSON_Macros

extension Twilio.Numbers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1Eligibility: Hashable, Sendable, JSON.Coded {
        public var results: [JSON]?

        public init(results: [JSON]? = nil) {
            self.results = results
        }
    }
}
