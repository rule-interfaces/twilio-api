public import JSON
public import JSON_Macros

extension Twilio.Lookups {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReassignedNumberInfo: Hashable, Sendable, JSON.Coded {
        public var lastVerifiedDate: String?
        public var isNumberReassigned: String?
        public var errorCode: String?

        public init(lastVerifiedDate: String? = nil, isNumberReassigned: String? = nil, errorCode: String? = nil) {
            self.lastVerifiedDate = lastVerifiedDate
            self.isNumberReassigned = isNumberReassigned
            self.errorCode = errorCode
        }
    }
}
