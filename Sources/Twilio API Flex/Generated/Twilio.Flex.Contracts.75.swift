public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1.Account {
    public struct Provision: Sendable {
        package let contract: TwilioFlexContracts.API
    }
}

extension Twilio.Flex.Path.V1.Account {
    public var provision: Twilio.Flex.Path.V1.Account.Provision { .init(contract: contract) }
}
