public import JSON
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallWrapUpRelayData: Hashable, Sendable, JSON.Coded {
        public var sessionId: String
        public var sequenceNumber: Int64
        public var callWrapUp: Twilio.Insights.CallWrapUpEvent

        public init(sessionId: String, sequenceNumber: Int64, callWrapUp: Twilio.Insights.CallWrapUpEvent) {
            self.sessionId = sessionId
            self.sequenceNumber = sequenceNumber
            self.callWrapUp = callWrapUp
        }
    }
}
