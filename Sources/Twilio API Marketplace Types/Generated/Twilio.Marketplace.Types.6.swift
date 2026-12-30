public import JSON
public import JSON_Macros

extension Twilio.Marketplace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReferralConversion: Hashable, Sendable, JSON.Coded {
        public var convertedAccountSid: String?

        public init(convertedAccountSid: String? = nil) {
            self.convertedAccountSid = convertedAccountSid
        }
    }
}
