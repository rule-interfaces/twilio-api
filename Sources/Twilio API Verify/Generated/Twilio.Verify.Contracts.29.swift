public import Twilio_API_Verify_Types

extension Twilio.Verify.Path.V2 {
    public struct SafeList: Sendable {
        package let contract: TwilioVerifyContracts.API
    }
}

extension Twilio.Verify.Path.V2 {
    public var safeList: Twilio.Verify.Path.V2.SafeList { .init(contract: contract) }
}
