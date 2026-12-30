public import Twilio_API_Wireless_Types

extension Twilio.Wireless {
    public struct Path: Sendable {
        package let contract: TwilioWirelessContracts.API

        public init(_ api: TwilioWirelessContracts.API) { contract = api }
    }
}
