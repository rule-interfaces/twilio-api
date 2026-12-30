public import Twilio_API_Preview_Types

extension Twilio.Preview.Path.Marketplace.InstalledAddOn {
    public struct Extension: Sendable {
        package let contract: TwilioPreviewContracts.API
        package let installedAddOnSid: String
        package let sid: String
    }
}

extension Twilio.Preview.Path.Marketplace.InstalledAddOn {
    public func `extension`(_ sid: String) -> Twilio.Preview.Path.Marketplace.InstalledAddOn.Extension { .init(contract: contract, installedAddOnSid: installedAddOnSid, sid: sid) }
}

extension Twilio.Preview.Path.Marketplace.InstalledAddOn.Extension {
    public func get() async throws(Twilio.Preview.Failure) -> Twilio.Preview.MarketplaceInstalledAddOnExtension {
        try await self.contract.marketplace.installedAddOns.extensions.get(installedAddOnSid: self.installedAddOnSid, sid: self.sid)
    }

    public func update(enabled: Bool) async throws(Twilio.Preview.Failure) -> Twilio.Preview.MarketplaceInstalledAddOnExtension {
        try await self.contract.marketplace.installedAddOns.extensions.update(
            installedAddOnSid: self.installedAddOnSid,
            sid: self.sid,
            TwilioPreviewContracts.API.Marketplace.InstalledAddOns.Extensions.Request.Update(enabled: enabled)
        )
    }
}
