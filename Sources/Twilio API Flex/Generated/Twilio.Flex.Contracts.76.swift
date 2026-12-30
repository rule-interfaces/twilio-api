public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1.Account.Provision {
    public struct Status: Sendable {
        package let contract: TwilioFlexContracts.API
    }
}

extension Twilio.Flex.Path.V1.Account.Provision {
    public var status: Twilio.Flex.Path.V1.Account.Provision.Status { .init(contract: contract) }
}

extension Twilio.Flex.Path.V1.Account.Provision.Status {
    public func get() async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1ProvisioningStatus { try await self.contract.v1.account.provision.status.get() }
}
