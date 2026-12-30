public import Twilio_API_Verify_Types

extension Twilio.Verify.Path.V2.Service {
    public struct AitProtection: Sendable {
        package let contract: TwilioVerifyContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Verify.Path.V2.Service {
    public var aitProtection: Twilio.Verify.Path.V2.Service.AitProtection { .init(contract: contract, serviceSid: serviceSid) }
}
