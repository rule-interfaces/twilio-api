public import Twilio_API_Verify_Types

extension Twilio.Verify {
    public struct Path: Sendable {
        package let contract: TwilioVerifyContracts.API

        public init(_ api: TwilioVerifyContracts.API) { contract = api }
    }
}
