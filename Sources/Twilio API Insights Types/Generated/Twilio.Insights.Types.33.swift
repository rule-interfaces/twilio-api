public import JSON
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InterruptRelayData: Hashable, Sendable, JSON.Coded {
        public var sessionId: String
        public var sequenceNumber: Int64
        public var interrupt: Twilio.Insights.InterruptEvent

        public init(sessionId: String, sequenceNumber: Int64, interrupt: Twilio.Insights.InterruptEvent) {
            self.sessionId = sessionId
            self.sequenceNumber = sequenceNumber
            self.interrupt = interrupt
        }
    }
}
