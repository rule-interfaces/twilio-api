public import JSON
public import JSON_Macros
public import Twilio

extension Twilio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Balance: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var balance: String?
        public var currency: String?

        public init(accountSid: String? = nil, balance: String? = nil, currency: String? = nil) {
            self.accountSid = accountSid
            self.balance = balance
            self.currency = currency
        }
    }
}
