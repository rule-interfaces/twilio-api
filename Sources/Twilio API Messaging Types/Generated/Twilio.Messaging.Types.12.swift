public import JSON
public import JSON_Macros

extension Twilio.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1BrandRegistrationsBrandRegistrationOtp: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var brandRegistrationSid: String?

        public init(accountSid: String? = nil, brandRegistrationSid: String? = nil) {
            self.accountSid = accountSid
            self.brandRegistrationSid = brandRegistrationSid
        }
    }
}
