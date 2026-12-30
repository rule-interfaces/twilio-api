public import Twilio_API_Flex_Types

extension Twilio.Flex {
    public struct Path: Sendable {
        package let contract: TwilioFlexContracts.API

        public init(_ api: TwilioFlexContracts.API) { contract = api }
    }
}
