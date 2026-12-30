public import JSON
public import JSON_Macros

extension Twilio.Lookups {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReassignedNumberParameters: Hashable, Sendable, JSON.Coded {
        public var lastVerifiedDate: String?

        public init(lastVerifiedDate: String? = nil) {
            self.lastVerifiedDate = lastVerifiedDate
        }
    }
}
