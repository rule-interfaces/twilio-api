public import JSON
public import JSON_Macros

extension Twilio.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WhatsappAuthentication: Hashable, Sendable, JSON.Coded {
        public var actions: [Twilio.Content.AuthenticationAction]
        public var addSecurityRecommendation: Bool?
        public var codeExpirationMinutes: Double?

        public init(actions: [Twilio.Content.AuthenticationAction], addSecurityRecommendation: Bool? = nil, codeExpirationMinutes: Double? = nil) {
            self.actions = actions
            self.addSecurityRecommendation = addSecurityRecommendation
            self.codeExpirationMinutes = codeExpirationMinutes
        }
    }
}
