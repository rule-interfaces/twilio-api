public import Twilio_API_Supersim_Types

extension Twilio.Supersim.Path.V1.NetworkAccessProfile {
    public struct Network: Sendable {
        package let contract: TwilioSupersimContracts.API
        package let networkAccessProfileSid: String
        package let sid: String
    }
}

extension Twilio.Supersim.Path.V1.NetworkAccessProfile {
    public func network(_ sid: String) -> Twilio.Supersim.Path.V1.NetworkAccessProfile.Network { .init(contract: contract, networkAccessProfileSid: networkAccessProfileSid, sid: sid) }
}

extension Twilio.Supersim.Path.V1.NetworkAccessProfile.Network {
    public func get() async throws(Twilio.Supersim.Failure) -> Twilio.Supersim.NetworkAccessProfileNetwork {
        try await self.contract.v1.networkAccessProfiles.networks.get(networkAccessProfileSid: self.networkAccessProfileSid, sid: self.sid)
    }

    public func delete() async throws(Twilio.Supersim.Failure) {
        try await self.contract.v1.networkAccessProfiles.networks.delete(networkAccessProfileSid: self.networkAccessProfileSid, sid: self.sid)
    }
}
