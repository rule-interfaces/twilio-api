public import JSON
public import JSON_Macros

extension Twilio.Lookups {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallerNameInfo: Hashable, Sendable, JSON.Coded {
        public var callerName: String?
        public var callerType: String?
        public var errorCode: Int64?

        public init(callerName: String? = nil, callerType: String? = nil, errorCode: Int64? = nil) {
            self.callerName = callerName
            self.callerType = callerType
            self.errorCode = errorCode
        }
    }
}
