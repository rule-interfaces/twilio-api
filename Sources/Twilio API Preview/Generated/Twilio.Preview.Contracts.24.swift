public import Twilio_API_Preview_Types

extension Twilio.Preview.Path.Marketplace {
    public struct AvailableAddOns: Sendable {
        package let contract: TwilioPreviewContracts.API
    }
}

extension Twilio.Preview.Path.Marketplace {
    public var availableAddOns: Twilio.Preview.Path.Marketplace.AvailableAddOns { .init(contract: contract) }
}

extension Twilio.Preview.Path.Marketplace.AvailableAddOns {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Preview.Failure) -> TwilioPreviewContracts.API.Marketplace.AvailableAddOns.Reply.List {
        try await self.contract.marketplace.availableAddOns.list(TwilioPreviewContracts.API.Marketplace.AvailableAddOns.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }
}
