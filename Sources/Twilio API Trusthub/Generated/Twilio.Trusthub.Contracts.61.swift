public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1.CustomerProfile {
    public struct ChannelEndpointAssignment: Sendable {
        package let contract: TwilioTrusthubContracts.API
        package let customerProfileSid: String
        package let sid: String
    }
}

extension Twilio.Trusthub.Path.V1.CustomerProfile {
    public func channelEndpointAssignment(_ sid: String) -> Twilio.Trusthub.Path.V1.CustomerProfile.ChannelEndpointAssignment {
        .init(contract: contract, customerProfileSid: customerProfileSid, sid: sid)
    }
}

extension Twilio.Trusthub.Path.V1.CustomerProfile.ChannelEndpointAssignment {
    public func get() async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.CustomerProfileChannelEndpointAssignment {
        try await self.contract.v1.customerProfiles.channelEndpointAssignments.get(customerProfileSid: self.customerProfileSid, sid: self.sid)
    }

    public func delete() async throws(Twilio.Trusthub.Failure) {
        try await self.contract.v1.customerProfiles.channelEndpointAssignments.delete(customerProfileSid: self.customerProfileSid, sid: self.sid)
    }
}
