public import Twilio_API_Marketplace_Types

extension Twilio.Marketplace.Path {
    public struct V1: Sendable {
        package let contract: TwilioMarketplaceContracts.API
    }
}

extension Twilio.Marketplace.Path {
    public var v1: Twilio.Marketplace.Path.V1 { .init(contract: contract) }
}
