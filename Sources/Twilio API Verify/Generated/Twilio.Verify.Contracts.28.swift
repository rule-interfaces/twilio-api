public import Twilio_API_Verify_Types

extension Twilio.Verify.Path.V2 {
    public struct Forms: Sendable {
        package let contract: TwilioVerifyContracts.API
    }
}

extension Twilio.Verify.Path.V2 {
    public var forms: Twilio.Verify.Path.V2.Forms { .init(contract: contract) }
}
