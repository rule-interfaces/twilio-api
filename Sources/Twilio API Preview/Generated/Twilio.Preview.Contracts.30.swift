public import Twilio_API_Preview_Types

extension Twilio.Preview.Path.Marketplace.InstalledAddOn {
    public struct Extensions: Sendable {
        package let contract: TwilioPreviewContracts.API
        package let installedAddOnSid: String
    }
}

extension Twilio.Preview.Path.Marketplace.InstalledAddOn {
    public var extensions: Twilio.Preview.Path.Marketplace.InstalledAddOn.Extensions { .init(contract: contract, installedAddOnSid: installedAddOnSid) }
}

extension Twilio.Preview.Path.Marketplace.InstalledAddOn.Extensions {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Preview.Failure) -> TwilioPreviewContracts.API.Marketplace.InstalledAddOns.Extensions.Reply.List {
        try await self.contract.marketplace.installedAddOns.extensions.list(
            installedAddOnSid: self.installedAddOnSid,
            TwilioPreviewContracts.API.Marketplace.InstalledAddOns.Extensions.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
