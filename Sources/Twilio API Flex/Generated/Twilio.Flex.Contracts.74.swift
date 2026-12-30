public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1 {
    public struct Account: Sendable {
        package let contract: TwilioFlexContracts.API
    }
}

extension Twilio.Flex.Path.V1 {
    public var account: Twilio.Flex.Path.V1.Account { .init(contract: contract) }
}
