public import Twilio_API_Marketplace_Types

extension Twilio.Marketplace.Path.V1 {
    public struct InstalledAddOn: Sendable {
        package let contract: TwilioMarketplaceContracts.API
        package let installedAddOnSid: String
    }
}

extension Twilio.Marketplace.Path.V1 {
    public func installedAddOn(_ installedAddOnSid: String) -> Twilio.Marketplace.Path.V1.InstalledAddOn { .init(contract: contract, installedAddOnSid: installedAddOnSid) }
}

extension Twilio.Marketplace.Path.V1.InstalledAddOn {
    public func usage(
        billableItems: [TwilioMarketplaceContracts.API.V1.InstalledAddOns.Request.Usage.BillableItems],
        totalSubmitted: Double? = nil
    ) async throws(Twilio.Marketplace.Failure) -> Twilio.Marketplace.InstalledAddOnUsage {
        try await self.contract.v1.installedAddOns.usage(
            installedAddOnSid: self.installedAddOnSid,
            TwilioMarketplaceContracts.API.V1.InstalledAddOns.Request.Usage(billableItems: billableItems, totalSubmitted: totalSubmitted)
        )
    }

    public func get() async throws(Twilio.Marketplace.Failure) -> Twilio.Marketplace.InstalledAddOn { try await self.contract.v1.installedAddOns.get(installedAddOnSid: self.installedAddOnSid) }

    public func update(configuration: [String: String]? = nil, uniqueName: String? = nil) async throws(Twilio.Marketplace.Failure) -> Twilio.Marketplace.InstalledAddOn {
        try await self.contract.v1.installedAddOns.update(
            installedAddOnSid: self.installedAddOnSid,
            TwilioMarketplaceContracts.API.V1.InstalledAddOns.Request.Update(configuration: configuration, uniqueName: uniqueName)
        )
    }

    public func delete() async throws(Twilio.Marketplace.Failure) { try await self.contract.v1.installedAddOns.delete(installedAddOnSid: self.installedAddOnSid) }
}
