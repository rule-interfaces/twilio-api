public import Twilio_API_Preview_Types

extension Twilio.Preview.Path.Marketplace.AvailableAddOn {
    public struct Extensions: Sendable {
        package let contract: TwilioPreviewContracts.API
        package let availableAddOnSid: String
    }
}

extension Twilio.Preview.Path.Marketplace.AvailableAddOn {
    public var extensions: Twilio.Preview.Path.Marketplace.AvailableAddOn.Extensions { .init(contract: contract, availableAddOnSid: availableAddOnSid) }
}

extension Twilio.Preview.Path.Marketplace.AvailableAddOn.Extensions {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Preview.Failure) -> TwilioPreviewContracts.API.Marketplace.AvailableAddOns.Extensions.Reply.List {
        try await self.contract.marketplace.availableAddOns.extensions.list(
            availableAddOnSid: self.availableAddOnSid,
            TwilioPreviewContracts.API.Marketplace.AvailableAddOns.Extensions.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
