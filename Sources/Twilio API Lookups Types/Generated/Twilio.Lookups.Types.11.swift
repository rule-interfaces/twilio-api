public import JSON
public import JSON_Macros

extension Twilio.Lookups {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallForwardingInfo: Hashable, Sendable, JSON.Coded {
        public var callForwardingEnabled: Bool?
        public var errorCode: Int32?

        public init(callForwardingEnabled: Bool? = nil, errorCode: Int32? = nil) {
            self.callForwardingEnabled = callForwardingEnabled
            self.errorCode = errorCode
        }
    }
}
