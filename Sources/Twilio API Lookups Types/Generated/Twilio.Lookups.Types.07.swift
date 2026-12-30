public import JSON
public import JSON_Macros

extension Twilio.Lookups {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JobThresholds: Hashable, Sendable, JSON.Coded {
        public var error: Double?

        public init(error: Double? = nil) {
            self.error = error
        }
    }
}
