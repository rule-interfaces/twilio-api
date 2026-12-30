public import Twilio_API_Verify_Types

extension Twilio.Verify.Path {
    public struct V2: Sendable {
        package let contract: TwilioVerifyContracts.API
    }
}

extension Twilio.Verify.Path {
    public var v2: Twilio.Verify.Path.V2 { .init(contract: contract) }
}
