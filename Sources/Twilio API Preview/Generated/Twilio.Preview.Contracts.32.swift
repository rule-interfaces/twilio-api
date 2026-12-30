public import Twilio_API_Preview_Types

extension Twilio.Preview.Path {
    public struct Wireless: Sendable {
        package let contract: TwilioPreviewContracts.API
    }
}

extension Twilio.Preview.Path {
    public var wireless: Twilio.Preview.Path.Wireless { .init(contract: contract) }
}
