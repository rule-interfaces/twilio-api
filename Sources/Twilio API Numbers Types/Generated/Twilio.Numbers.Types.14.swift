import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Numbers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1SmsVerification: Hashable, Sendable, JSON.Coded {
        public var to: String?
        @Named("verificationSid")
        public var verificationSid: String?
        @Named("sendCodeAttempts")
        public var sendCodeAttempts: [Twilio.Numbers.V1SmsVerification.SendCodeAttempts]?

        public init(to: String? = nil, verificationSid: String? = nil, sendCodeAttempts: [Twilio.Numbers.V1SmsVerification.SendCodeAttempts]? = nil) {
            self.to = to
            self.verificationSid = verificationSid
            self.sendCodeAttempts = sendCodeAttempts
        }
    }
}

extension Twilio.Numbers.V1SmsVerification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendCodeAttempts: Hashable, Sendable, JSON.Coded {
        @Named("attemptSid")
        public var attemptSid: String?
        public var time: String?

        public init(attemptSid: String? = nil, time: String? = nil) {
            self.attemptSid = attemptSid
            self.time = time
        }
    }
}
