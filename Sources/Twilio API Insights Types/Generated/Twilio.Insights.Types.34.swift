public import JSON
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LastTokenReceivedRelayData: Hashable, Sendable, JSON.Coded {
        public var sessionId: String
        public var sequenceNumber: Int64
        public var lastTokenReceived: Twilio.Insights.LastTokenReceivedEvent

        public init(sessionId: String, sequenceNumber: Int64, lastTokenReceived: Twilio.Insights.LastTokenReceivedEvent) {
            self.sessionId = sessionId
            self.sequenceNumber = sequenceNumber
            self.lastTokenReceived = lastTokenReceived
        }
    }
}
