public import Coder
public import IETF_RFC_3986
public import Twilio_API_Voice_Types

extension Twilio.Voice.Path.V1.ConnectionPolicy {
    public struct Targets: Sendable {
        package let contract: TwilioVoiceContracts.API
        package let connectionPolicySid: String
    }
}

extension Twilio.Voice.Path.V1.ConnectionPolicy {
    public var targets: Twilio.Voice.Path.V1.ConnectionPolicy.Targets { .init(contract: contract, connectionPolicySid: connectionPolicySid) }
}

extension Twilio.Voice.Path.V1.ConnectionPolicy.Targets {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Voice.Failure) -> TwilioVoiceContracts.API.V1.ConnectionPolicies.Targets.Reply.List {
        try await self.contract.v1.connectionPolicies.targets.list(
            connectionPolicySid: self.connectionPolicySid,
            TwilioVoiceContracts.API.V1.ConnectionPolicies.Targets.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        target: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        friendlyName: String? = nil,
        priority: Int64? = nil,
        weight: Int64? = nil,
        enabled: Bool? = nil
    ) async throws(Twilio.Voice.Failure) -> Twilio.Voice.ConnectionPolicyTarget {
        try await self.contract.v1.connectionPolicies.targets.create(
            connectionPolicySid: self.connectionPolicySid,
            TwilioVoiceContracts.API.V1.ConnectionPolicies.Targets.Request.Create(target: target, friendlyName: friendlyName, priority: priority, weight: weight, enabled: enabled)
        )
    }
}
