public import Twilio_API_Preview_Types

extension Twilio.Preview.Path.Marketplace.AvailableAddOn {
    public struct Extension: Sendable {
        package let contract: TwilioPreviewContracts.API
        package let availableAddOnSid: String
        package let sid: String
    }
}

extension Twilio.Preview.Path.Marketplace.AvailableAddOn {
    public func `extension`(_ sid: String) -> Twilio.Preview.Path.Marketplace.AvailableAddOn.Extension { .init(contract: contract, availableAddOnSid: availableAddOnSid, sid: sid) }
}

extension Twilio.Preview.Path.Marketplace.AvailableAddOn.Extension {
    public func get() async throws(Twilio.Preview.Failure) -> Twilio.Preview.MarketplaceAvailableAddOnExtension {
        try await self.contract.marketplace.availableAddOns.extensions.get(availableAddOnSid: self.availableAddOnSid, sid: self.sid)
    }
}
