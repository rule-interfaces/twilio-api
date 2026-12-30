public import Twilio_API_Marketplace_Types

extension Twilio.Marketplace.Path.V1.AvailableAddOn {
    public struct Extensions: Sendable {
        package let contract: TwilioMarketplaceContracts.API
        package let availableAddOnSid: String
    }
}

extension Twilio.Marketplace.Path.V1.AvailableAddOn {
    public var extensions: Twilio.Marketplace.Path.V1.AvailableAddOn.Extensions { .init(contract: contract, availableAddOnSid: availableAddOnSid) }
}

extension Twilio.Marketplace.Path.V1.AvailableAddOn.Extensions {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Marketplace.Failure) -> TwilioMarketplaceContracts.API.V1.AvailableAddOns.Extensions.Reply.List {
        try await self.contract.v1.availableAddOns.extensions.list(
            availableAddOnSid: self.availableAddOnSid,
            TwilioMarketplaceContracts.API.V1.AvailableAddOns.Extensions.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
