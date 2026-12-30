public import Twilio_API_Marketplace_Types

extension Twilio.Marketplace.Path.V1 {
    public struct Listings: Sendable {
        package let contract: TwilioMarketplaceContracts.API
    }
}

extension Twilio.Marketplace.Path.V1 {
    public var listings: Twilio.Marketplace.Path.V1.Listings { .init(contract: contract) }
}

extension Twilio.Marketplace.Path.V1.Listings {
    public func get() async throws(Twilio.Marketplace.Failure) -> TwilioMarketplaceContracts.API.V1.Listings.Reply.Get { try await self.contract.v1.listings.get() }

    public func create(moduleInfo: String? = nil, configuration: String? = nil) async throws(Twilio.Marketplace.Failure) -> Twilio.Marketplace.ModuleDataManagement {
        try await self.contract.v1.listings.create(TwilioMarketplaceContracts.API.V1.Listings.Request.Create(moduleInfo: moduleInfo, configuration: configuration))
    }
}
