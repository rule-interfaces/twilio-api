public import Twilio_API_Preview_Types

extension Twilio.Preview.Path.Marketplace {
    public struct InstalledAddOns: Sendable {
        package let contract: TwilioPreviewContracts.API
    }
}

extension Twilio.Preview.Path.Marketplace {
    public var installedAddOns: Twilio.Preview.Path.Marketplace.InstalledAddOns { .init(contract: contract) }
}

extension Twilio.Preview.Path.Marketplace.InstalledAddOns {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Preview.Failure) -> TwilioPreviewContracts.API.Marketplace.InstalledAddOns.Reply.List {
        try await self.contract.marketplace.installedAddOns.list(TwilioPreviewContracts.API.Marketplace.InstalledAddOns.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(
        availableAddOnSid: String,
        acceptTermsOfService: Bool,
        configuration: [String: String]? = nil,
        uniqueName: String? = nil
    ) async throws(Twilio.Preview.Failure) -> Twilio.Preview.MarketplaceInstalledAddOn {
        try await self.contract.marketplace.installedAddOns.create(
            TwilioPreviewContracts.API.Marketplace.InstalledAddOns.Request.Create(
                availableAddOnSid: availableAddOnSid,
                acceptTermsOfService: acceptTermsOfService,
                configuration: configuration,
                uniqueName: uniqueName
            )
        )
    }
}
