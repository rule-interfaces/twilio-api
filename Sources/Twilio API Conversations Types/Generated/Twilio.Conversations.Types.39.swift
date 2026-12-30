public import JSON
public import JSON_Macros

extension Twilio.Conversations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2StatusTimeouts: Hashable, Sendable, JSON.Coded {
        public var inactive: Int64?
        public var closed: Int64?

        public init(inactive: Int64? = nil, closed: Int64? = nil) {
            self.inactive = inactive
            self.closed = closed
        }
    }
}
