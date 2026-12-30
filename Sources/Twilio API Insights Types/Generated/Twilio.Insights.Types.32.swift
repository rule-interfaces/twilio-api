public import JSON
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SttLatencyRelayData: Hashable, Sendable, JSON.Coded {
        public var sessionId: String
        public var sequenceNumber: Int64
        public var sttLatency: Twilio.Insights.LatencyEvent

        public init(sessionId: String, sequenceNumber: Int64, sttLatency: Twilio.Insights.LatencyEvent) {
            self.sessionId = sessionId
            self.sequenceNumber = sequenceNumber
            self.sttLatency = sttLatency
        }
    }
}
