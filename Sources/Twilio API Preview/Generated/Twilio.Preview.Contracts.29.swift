public import Twilio_API_Preview_Types

extension Twilio.Preview.Path.Marketplace {
    public struct InstalledAddOn: Sendable {
        package let contract: TwilioPreviewContracts.API
        package let installedAddOnSid: String
    }
}

extension Twilio.Preview.Path.Marketplace {
    public func installedAddOn(_ installedAddOnSid: String) -> Twilio.Preview.Path.Marketplace.InstalledAddOn { .init(contract: contract, installedAddOnSid: installedAddOnSid) }
}

extension Twilio.Preview.Path.Marketplace.InstalledAddOn {
    public func get() async throws(Twilio.Preview.Failure) -> Twilio.Preview.MarketplaceInstalledAddOn {
        try await self.contract.marketplace.installedAddOns.get(installedAddOnSid: self.installedAddOnSid)
    }

    public func update(configuration: [String: String]? = nil, uniqueName: String? = nil) async throws(Twilio.Preview.Failure) -> Twilio.Preview.MarketplaceInstalledAddOn {
        try await self.contract.marketplace.installedAddOns.update(
            installedAddOnSid: self.installedAddOnSid,
            TwilioPreviewContracts.API.Marketplace.InstalledAddOns.Request.Update(configuration: configuration, uniqueName: uniqueName)
        )
    }

    public func delete() async throws(Twilio.Preview.Failure) { try await self.contract.marketplace.installedAddOns.delete(installedAddOnSid: self.installedAddOnSid) }
}
