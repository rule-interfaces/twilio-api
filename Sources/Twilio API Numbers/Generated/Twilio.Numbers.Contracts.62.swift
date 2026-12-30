public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V1.CallerIds {
    public struct SmsVerificationChecks: Sendable {
        package let contract: TwilioNumbersContracts.API
    }
}

extension Twilio.Numbers.Path.V1.CallerIds {
    public var smsVerificationChecks: Twilio.Numbers.Path.V1.CallerIds.SmsVerificationChecks { .init(contract: contract) }
}

extension Twilio.Numbers.Path.V1.CallerIds.SmsVerificationChecks {
    public func create(to: String, verificationCode: String, friendlyName: String? = nil) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V1SmsVerificationCheck {
        try await self.contract.v1.callerIds.smsVerificationChecks.create(
            TwilioNumbersContracts.API.V1.CallerIds.SmsVerificationChecks.Request.Create(to: to, verificationCode: verificationCode, friendlyName: friendlyName)
        )
    }
}
