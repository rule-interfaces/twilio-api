public import Twilio_API_IAM_Types

extension Twilio.IAM {
    public struct Path: Sendable {
        package let contract: TwilioIAMContracts.API

        public init(_ api: TwilioIAMContracts.API) { contract = api }
    }
}
