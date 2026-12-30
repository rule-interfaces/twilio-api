public import Twilio_API_Supersim_Types

extension Twilio.Supersim.Path.V1 {
    public struct NetworkAccessProfile: Sendable {
        package let contract: TwilioSupersimContracts.API
        package let networkAccessProfileSid: String
    }
}

extension Twilio.Supersim.Path.V1 {
    public func networkAccessProfile(_ networkAccessProfileSid: String) -> Twilio.Supersim.Path.V1.NetworkAccessProfile { .init(contract: contract, networkAccessProfileSid: networkAccessProfileSid) }
}

extension Twilio.Supersim.Path.V1.NetworkAccessProfile {
    public func get() async throws(Twilio.Supersim.Failure) -> Twilio.Supersim.NetworkAccessProfile {
        try await self.contract.v1.networkAccessProfiles.get(networkAccessProfileSid: self.networkAccessProfileSid)
    }

    public func update(uniqueName: String? = nil) async throws(Twilio.Supersim.Failure) -> Twilio.Supersim.NetworkAccessProfile {
        try await self.contract.v1.networkAccessProfiles.update(
            networkAccessProfileSid: self.networkAccessProfileSid,
            TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Request.Update(uniqueName: uniqueName)
        )
    }
}
