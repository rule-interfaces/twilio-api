public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub {
    public struct Path: Sendable {
        package let contract: TwilioTrusthubContracts.API

        public init(_ api: TwilioTrusthubContracts.API) { contract = api }
    }
}
