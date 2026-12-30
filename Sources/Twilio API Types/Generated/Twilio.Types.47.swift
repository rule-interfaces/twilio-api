public import JSON
public import JSON_Macros
public import Twilio

extension Twilio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidationRequest: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var callSid: String?
        public var friendlyName: String?
        public var phoneNumber: String?
        public var validationCode: String?

        public init(accountSid: String? = nil, callSid: String? = nil, friendlyName: String? = nil, phoneNumber: String? = nil, validationCode: String? = nil) {
            self.accountSid = accountSid
            self.callSid = callSid
            self.friendlyName = friendlyName
            self.phoneNumber = phoneNumber
            self.validationCode = validationCode
        }
    }
}
