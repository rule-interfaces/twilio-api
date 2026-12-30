public import JSON
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfigurationsRelayData: Hashable, Sendable, JSON.Coded {
        public var sessionId: String
        public var sequenceNumber: Int64
        public var configurations: Twilio.Insights.ConfigurationEvent

        public init(sessionId: String, sequenceNumber: Int64, configurations: Twilio.Insights.ConfigurationEvent) {
            self.sessionId = sessionId
            self.sequenceNumber = sequenceNumber
            self.configurations = configurations
        }
    }
}
