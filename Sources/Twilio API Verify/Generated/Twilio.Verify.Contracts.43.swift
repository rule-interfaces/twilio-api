public import Twilio_API_Verify_Types

extension Twilio.Verify.Path.V2.Service {
    public struct Passkeys: Sendable {
        package let contract: TwilioVerifyContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Verify.Path.V2.Service {
    public var passkeys: Twilio.Verify.Path.V2.Service.Passkeys { .init(contract: contract, serviceSid: serviceSid) }
}
