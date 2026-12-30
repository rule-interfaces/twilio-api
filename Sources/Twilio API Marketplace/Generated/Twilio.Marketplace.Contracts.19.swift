public import Twilio_API_Marketplace_Types

extension Twilio.Marketplace.Path.V1.AvailableAddOn {
    public struct Extension: Sendable {
        package let contract: TwilioMarketplaceContracts.API
        package let availableAddOnSid: String
        package let sid: String
    }
}

extension Twilio.Marketplace.Path.V1.AvailableAddOn {
    public func `extension`(_ sid: String) -> Twilio.Marketplace.Path.V1.AvailableAddOn.Extension { .init(contract: contract, availableAddOnSid: availableAddOnSid, sid: sid) }
}

extension Twilio.Marketplace.Path.V1.AvailableAddOn.Extension {
    public func get() async throws(Twilio.Marketplace.Failure) -> Twilio.Marketplace.AvailableAddOnExtension {
        try await self.contract.v1.availableAddOns.extensions.get(availableAddOnSid: self.availableAddOnSid, sid: self.sid)
    }
}
