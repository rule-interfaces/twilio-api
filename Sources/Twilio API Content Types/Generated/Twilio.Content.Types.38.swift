public import JSON
public import JSON_Macros

extension Twilio.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayOffsiteCardPay: Hashable, Sendable, JSON.Coded {
        public var lastFourDigits: String
        public var credentialId: String

        public init(lastFourDigits: String, credentialId: String) {
            self.lastFourDigits = lastFourDigits
            self.credentialId = credentialId
        }
    }
}
