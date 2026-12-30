public import Twilio_API_Wireless_Types

extension Twilio.Wireless.Path {
    public struct V1: Sendable {
        package let contract: TwilioWirelessContracts.API
    }
}

extension Twilio.Wireless.Path {
    public var v1: Twilio.Wireless.Path.V1 { .init(contract: contract) }
}
