public import JSON
public import JSON_Macros

extension Twilio.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2RcsComplianceResponse: Hashable, Sendable, JSON.Coded {
        public var registrationSid: String
        public var countries: [Twilio.Messaging.V2RcsComplianceCountryResponse]?

        public init(registrationSid: String, countries: [Twilio.Messaging.V2RcsComplianceCountryResponse]? = nil) {
            self.registrationSid = registrationSid
            self.countries = countries
        }
    }
}
