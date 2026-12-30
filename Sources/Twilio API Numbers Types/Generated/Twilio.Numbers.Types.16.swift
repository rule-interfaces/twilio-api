import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Numbers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1VoiceVerification: Hashable, Sendable, JSON.Coded {
        @Named("accountSid")
        public var accountSid: String?
        @Named("phoneNumber")
        public var phoneNumber: String?
        @Named("friendlyName")
        public var friendlyName: String?
        @Named("validationCode")
        public var validationCode: String?
        @Named("callSid")
        public var callSid: String?

        public init(accountSid: String? = nil, phoneNumber: String? = nil, friendlyName: String? = nil, validationCode: String? = nil, callSid: String? = nil) {
            self.accountSid = accountSid
            self.phoneNumber = phoneNumber
            self.friendlyName = friendlyName
            self.validationCode = validationCode
            self.callSid = callSid
        }
    }
}
