public import Twilio_API_Preview_Types

extension Twilio.Preview.Path {
    public struct Marketplace: Sendable {
        package let contract: TwilioPreviewContracts.API
    }
}

extension Twilio.Preview.Path {
    public var marketplace: Twilio.Preview.Path.Marketplace { .init(contract: contract) }
}
