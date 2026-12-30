public import Twilio_API_Marketplace_Types

extension Twilio.Marketplace.Path.V1 {
    public struct AvailableAddOn: Sendable {
        package let contract: TwilioMarketplaceContracts.API
        package let availableAddOnSid: String
    }
}

extension Twilio.Marketplace.Path.V1 {
    public func availableAddOn(_ availableAddOnSid: String) -> Twilio.Marketplace.Path.V1.AvailableAddOn { .init(contract: contract, availableAddOnSid: availableAddOnSid) }
}

extension Twilio.Marketplace.Path.V1.AvailableAddOn {
    public func get() async throws(Twilio.Marketplace.Failure) -> Twilio.Marketplace.AvailableAddOn { try await self.contract.v1.availableAddOns.get(availableAddOnSid: self.availableAddOnSid) }
}
