public import JSON
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LanguageChangedRelayData: Hashable, Sendable, JSON.Coded {
        public var sessionId: String
        public var sequenceNumber: Int64
        public var languageChanged: Twilio.Insights.LanguageChangedEvent

        public init(sessionId: String, sequenceNumber: Int64, languageChanged: Twilio.Insights.LanguageChangedEvent) {
            self.sessionId = sessionId
            self.sequenceNumber = sequenceNumber
            self.languageChanged = languageChanged
        }
    }
}
