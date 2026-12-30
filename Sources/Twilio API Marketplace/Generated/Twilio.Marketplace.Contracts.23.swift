public import Twilio_API_Marketplace_Types

extension Twilio.Marketplace.Path.V1 {
    public struct ListingStep: Sendable {
        package let contract: TwilioMarketplaceContracts.API
        package let sid: String
    }
}

extension Twilio.Marketplace.Path.V1 {
    public func listing(_ sid: String) -> Twilio.Marketplace.Path.V1.ListingStep { .init(contract: contract, sid: sid) }
}

extension Twilio.Marketplace.Path.V1.ListingStep {
    public func get() async throws(Twilio.Marketplace.Failure) -> Twilio.Marketplace.ModuleDataManagement { try await self.contract.v1.listing.get(sid: self.sid) }

    public func update(
        moduleInfo: String? = nil,
        description: String? = nil,
        documentation: String? = nil,
        policies: String? = nil,
        support: String? = nil,
        configuration: String? = nil,
        pricing: String? = nil
    ) async throws(Twilio.Marketplace.Failure) -> Twilio.Marketplace.ModuleDataManagement {
        try await self.contract.v1.listing.update(
            sid: self.sid,
            TwilioMarketplaceContracts.API.V1.Listing.Request.Update(
                moduleInfo: moduleInfo,
                description: description,
                documentation: documentation,
                policies: policies,
                support: support,
                configuration: configuration,
                pricing: pricing
            )
        )
    }
}
