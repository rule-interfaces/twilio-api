public import JSON
public import JSON_Macros

extension Twilio.Lookups {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineStatusInfo: Hashable, Sendable, JSON.Coded {
        public var status: String?
        public var errorCode: Int64?

        public init(status: String? = nil, errorCode: Int64? = nil) {
            self.status = status
            self.errorCode = errorCode
        }
    }
}
