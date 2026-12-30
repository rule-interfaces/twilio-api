public import Twilio_API_Marketplace_Types

extension Twilio.Marketplace {
    public struct Path: Sendable {
        package let contract: TwilioMarketplaceContracts.API

        public init(_ api: TwilioMarketplaceContracts.API) { contract = api }
    }
}
