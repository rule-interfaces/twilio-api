public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V2.Instance {
    public struct Users: Sendable {
        package let contract: TwilioFlexContracts.API
        package let instanceSid: String
    }
}

extension Twilio.Flex.Path.V2.Instance {
    public var users: Twilio.Flex.Path.V2.Instance.Users { .init(contract: contract, instanceSid: instanceSid) }
}
