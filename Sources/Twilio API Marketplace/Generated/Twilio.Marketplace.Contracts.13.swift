public import Twilio_API_Marketplace_Types

extension Twilio.Marketplace.Path.V1 {
    public struct InstalledAddOns: Sendable {
        package let contract: TwilioMarketplaceContracts.API
    }
}

extension Twilio.Marketplace.Path.V1 {
    public var installedAddOns: Twilio.Marketplace.Path.V1.InstalledAddOns { .init(contract: contract) }
}

extension Twilio.Marketplace.Path.V1.InstalledAddOns {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Marketplace.Failure) -> TwilioMarketplaceContracts.API.V1.InstalledAddOns.Reply.List {
        try await self.contract.v1.installedAddOns.list(TwilioMarketplaceContracts.API.V1.InstalledAddOns.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(
        availableAddOnSid: String,
        acceptTermsOfService: Bool,
        configuration: [String: String]? = nil,
        uniqueName: String? = nil
    ) async throws(Twilio.Marketplace.Failure) -> Twilio.Marketplace.InstalledAddOn {
        try await self.contract.v1.installedAddOns.create(
            TwilioMarketplaceContracts.API.V1.InstalledAddOns.Request.Create(
                availableAddOnSid: availableAddOnSid,
                acceptTermsOfService: acceptTermsOfService,
                configuration: configuration,
                uniqueName: uniqueName
            )
        )
    }
}
