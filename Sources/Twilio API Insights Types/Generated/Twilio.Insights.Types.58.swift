public import JSON
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VoiceIntegrity: Hashable, Sendable, JSON.Coded {
        public var enabledCalls: Int64?
        public var enabledPercentage: Double?
        public var callsPerBundle: [Twilio.Insights.VoiceIntegrityCallsPerBundle]?

        public init(enabledCalls: Int64? = nil, enabledPercentage: Double? = nil, callsPerBundle: [Twilio.Insights.VoiceIntegrityCallsPerBundle]? = nil) {
            self.enabledCalls = enabledCalls
            self.enabledPercentage = enabledPercentage
            self.callsPerBundle = callsPerBundle
        }
    }
}
