public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1.CustomerProfile {
    public struct EntityAssignment: Sendable {
        package let contract: TwilioTrusthubContracts.API
        package let customerProfileSid: String
        package let sid: String
    }
}

extension Twilio.Trusthub.Path.V1.CustomerProfile {
    public func entityAssignment(_ sid: String) -> Twilio.Trusthub.Path.V1.CustomerProfile.EntityAssignment { .init(contract: contract, customerProfileSid: customerProfileSid, sid: sid) }
}

extension Twilio.Trusthub.Path.V1.CustomerProfile.EntityAssignment {
    public func get() async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.CustomerProfileEntityAssignment {
        try await self.contract.v1.customerProfiles.entityAssignments.get(customerProfileSid: self.customerProfileSid, sid: self.sid)
    }

    public func delete() async throws(Twilio.Trusthub.Failure) { try await self.contract.v1.customerProfiles.entityAssignments.delete(customerProfileSid: self.customerProfileSid, sid: self.sid) }
}
