public import Twilio_API_Marketplace_Types

extension Twilio.Marketplace.Path.V1.InstalledAddOn {
    public struct Extensions: Sendable {
        package let contract: TwilioMarketplaceContracts.API
        package let installedAddOnSid: String
    }
}

extension Twilio.Marketplace.Path.V1.InstalledAddOn {
    public var extensions: Twilio.Marketplace.Path.V1.InstalledAddOn.Extensions { .init(contract: contract, installedAddOnSid: installedAddOnSid) }
}

extension Twilio.Marketplace.Path.V1.InstalledAddOn.Extensions {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Marketplace.Failure) -> TwilioMarketplaceContracts.API.V1.InstalledAddOns.Extensions.Reply.List {
        try await self.contract.v1.installedAddOns.extensions.list(
            installedAddOnSid: self.installedAddOnSid,
            TwilioMarketplaceContracts.API.V1.InstalledAddOns.Extensions.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
