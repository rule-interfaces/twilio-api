public import Twilio_API_Preview_Types

extension Twilio.Preview.Path.Marketplace {
    public struct AvailableAddOn: Sendable {
        package let contract: TwilioPreviewContracts.API
        package let availableAddOnSid: String
    }
}

extension Twilio.Preview.Path.Marketplace {
    public func availableAddOn(_ availableAddOnSid: String) -> Twilio.Preview.Path.Marketplace.AvailableAddOn { .init(contract: contract, availableAddOnSid: availableAddOnSid) }
}

extension Twilio.Preview.Path.Marketplace.AvailableAddOn {
    public func get() async throws(Twilio.Preview.Failure) -> Twilio.Preview.MarketplaceAvailableAddOn {
        try await self.contract.marketplace.availableAddOns.get(availableAddOnSid: self.availableAddOnSid)
    }
}
