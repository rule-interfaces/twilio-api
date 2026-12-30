public import Twilio_API_Marketplace_Types

extension Twilio.Marketplace.Path.V1 {
    public struct AvailableAddOns: Sendable {
        package let contract: TwilioMarketplaceContracts.API
    }
}

extension Twilio.Marketplace.Path.V1 {
    public var availableAddOns: Twilio.Marketplace.Path.V1.AvailableAddOns { .init(contract: contract) }
}

extension Twilio.Marketplace.Path.V1.AvailableAddOns {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Marketplace.Failure) -> TwilioMarketplaceContracts.API.V1.AvailableAddOns.Reply.List {
        try await self.contract.v1.availableAddOns.list(TwilioMarketplaceContracts.API.V1.AvailableAddOns.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }
}
