public import Twilio_API_Marketplace_Types

extension Twilio.Marketplace.Path.V1.InstalledAddOn {
    public struct Extension: Sendable {
        package let contract: TwilioMarketplaceContracts.API
        package let installedAddOnSid: String
        package let sid: String
    }
}

extension Twilio.Marketplace.Path.V1.InstalledAddOn {
    public func `extension`(_ sid: String) -> Twilio.Marketplace.Path.V1.InstalledAddOn.Extension { .init(contract: contract, installedAddOnSid: installedAddOnSid, sid: sid) }
}

extension Twilio.Marketplace.Path.V1.InstalledAddOn.Extension {
    public func get() async throws(Twilio.Marketplace.Failure) -> Twilio.Marketplace.InstalledAddOnExtension {
        try await self.contract.v1.installedAddOns.extensions.get(installedAddOnSid: self.installedAddOnSid, sid: self.sid)
    }

    public func update(enabled: Bool) async throws(Twilio.Marketplace.Failure) -> Twilio.Marketplace.InstalledAddOnExtension {
        try await self.contract.v1.installedAddOns.extensions.update(
            installedAddOnSid: self.installedAddOnSid,
            sid: self.sid,
            TwilioMarketplaceContracts.API.V1.InstalledAddOns.Extensions.Request.Update(enabled: enabled)
        )
    }
}
