public import Twilio_API_Marketplace_Types

extension Twilio.Marketplace.Path.V1 {
    public struct Listing: Sendable {
        package let contract: TwilioMarketplaceContracts.API
    }
}

extension Twilio.Marketplace.Path.V1 {
    public var listing: Twilio.Marketplace.Path.V1.Listing { .init(contract: contract) }
}
