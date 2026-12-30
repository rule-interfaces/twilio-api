import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Numbers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1SmsVerificationCheck: Hashable, Sendable, JSON.Coded {
        public var to: String?
        @Named("verificationSid")
        public var verificationSid: String?
        public var status: String?
        @Named("callerIdSid")
        public var callerIdSid: String?

        public init(to: String? = nil, verificationSid: String? = nil, status: String? = nil, callerIdSid: String? = nil) {
            self.to = to
            self.verificationSid = verificationSid
            self.status = status
            self.callerIdSid = callerIdSid
        }
    }
}
