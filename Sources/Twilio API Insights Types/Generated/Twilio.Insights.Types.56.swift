public import JSON
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorEvent: Hashable, Sendable, JSON.Coded {
        public var errorCode: Int32?
        public var message: String?

        public init(errorCode: Int32? = nil, message: String? = nil) {
            self.errorCode = errorCode
            self.message = message
        }
    }
}
