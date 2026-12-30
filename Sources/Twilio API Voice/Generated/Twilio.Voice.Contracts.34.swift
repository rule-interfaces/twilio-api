public import Coder
public import IETF_RFC_3986
public import Twilio_API_Voice_Types

extension Twilio.Voice.Path.V1.ConnectionPolicy {
    public struct Target: Sendable {
        package let contract: TwilioVoiceContracts.API
        package let connectionPolicySid: String
        package let sid: String
    }
}

extension Twilio.Voice.Path.V1.ConnectionPolicy {
    public func target(_ sid: String) -> Twilio.Voice.Path.V1.ConnectionPolicy.Target { .init(contract: contract, connectionPolicySid: connectionPolicySid, sid: sid) }
}

extension Twilio.Voice.Path.V1.ConnectionPolicy.Target {
    public func get() async throws(Twilio.Voice.Failure) -> Twilio.Voice.ConnectionPolicyTarget {
        try await self.contract.v1.connectionPolicies.targets.get(connectionPolicySid: self.connectionPolicySid, sid: self.sid)
    }

    public func update(
        friendlyName: String? = nil,
        target: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        priority: Int64? = nil,
        weight: Int64? = nil,
        enabled: Bool? = nil
    ) async throws(Twilio.Voice.Failure) -> Twilio.Voice.ConnectionPolicyTarget {
        try await self.contract.v1.connectionPolicies.targets.update(
            connectionPolicySid: self.connectionPolicySid,
            sid: self.sid,
            TwilioVoiceContracts.API.V1.ConnectionPolicies.Targets.Request.Update(friendlyName: friendlyName, target: target, priority: priority, weight: weight, enabled: enabled)
        )
    }

    public func delete() async throws(Twilio.Voice.Failure) { try await self.contract.v1.connectionPolicies.targets.delete(connectionPolicySid: self.connectionPolicySid, sid: self.sid) }
}
