public import JSON
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorRelayData: Hashable, Sendable, JSON.Coded {
        public var sessionId: String
        public var sequenceNumber: Int64
        public var error: Twilio.Insights.ErrorEvent

        public init(sessionId: String, sequenceNumber: Int64, error: Twilio.Insights.ErrorEvent) {
            self.sessionId = sessionId
            self.sequenceNumber = sequenceNumber
            self.error = error
        }
    }
}
