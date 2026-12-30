public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V1.CallerIds {
    public struct SmsVerifications: Sendable {
        package let contract: TwilioNumbersContracts.API
    }
}

extension Twilio.Numbers.Path.V1.CallerIds {
    public var smsVerifications: Twilio.Numbers.Path.V1.CallerIds.SmsVerifications { .init(contract: contract) }
}

extension Twilio.Numbers.Path.V1.CallerIds.SmsVerifications {
    public func create(to: String, locale: String? = nil, friendlyName: String? = nil) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V1SmsVerification {
        try await self.contract.v1.callerIds.smsVerifications.create(TwilioNumbersContracts.API.V1.CallerIds.SmsVerifications.Request.Create(to: to, locale: locale, friendlyName: friendlyName))
    }
}
