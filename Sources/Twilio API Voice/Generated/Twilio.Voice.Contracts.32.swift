public import Twilio_API_Voice_Types

extension Twilio.Voice.Path.V1 {
    public struct ConnectionPolicy: Sendable {
        package let contract: TwilioVoiceContracts.API
        package let connectionPolicySid: String
    }
}

extension Twilio.Voice.Path.V1 {
    public func connectionPolicy(_ connectionPolicySid: String) -> Twilio.Voice.Path.V1.ConnectionPolicy { .init(contract: contract, connectionPolicySid: connectionPolicySid) }
}

extension Twilio.Voice.Path.V1.ConnectionPolicy {
    public func get() async throws(Twilio.Voice.Failure) -> Twilio.Voice.ConnectionPolicy { try await self.contract.v1.connectionPolicies.get(connectionPolicySid: self.connectionPolicySid) }

    public func update(friendlyName: String? = nil) async throws(Twilio.Voice.Failure) -> Twilio.Voice.ConnectionPolicy {
        try await self.contract.v1.connectionPolicies.update(connectionPolicySid: self.connectionPolicySid, TwilioVoiceContracts.API.V1.ConnectionPolicies.Request.Update(friendlyName: friendlyName))
    }

    public func delete() async throws(Twilio.Voice.Failure) { try await self.contract.v1.connectionPolicies.delete(connectionPolicySid: self.connectionPolicySid) }
}
