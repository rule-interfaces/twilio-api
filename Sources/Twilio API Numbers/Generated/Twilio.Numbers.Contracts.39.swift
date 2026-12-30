public import Twilio_API_Numbers_Types

extension Twilio.Numbers {
    public struct Path: Sendable {
        package let contract: TwilioNumbersContracts.API

        public init(_ api: TwilioNumbersContracts.API) { contract = api }
    }
}
