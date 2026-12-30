public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1.CustomerProfile {
    public struct ProvisionalCopy: Sendable {
        package let contract: TwilioTrusthubContracts.API
        package let customerProfileSid: String
    }
}

extension Twilio.Trusthub.Path.V1.CustomerProfile {
    public var provisionalCopy: Twilio.Trusthub.Path.V1.CustomerProfile.ProvisionalCopy { .init(contract: contract, customerProfileSid: customerProfileSid) }
}

extension Twilio.Trusthub.Path.V1.CustomerProfile.ProvisionalCopy {
    public func get() async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.CustomerProfileProvisionalCopy {
        try await self.contract.v1.customerProfiles.provisionalCopy.get(customerProfileSid: self.customerProfileSid)
    }

    public func create() async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.CustomerProfileProvisionalCopy {
        try await self.contract.v1.customerProfiles.provisionalCopy.create(customerProfileSid: self.customerProfileSid)
    }
}
