public import Twilio_API_Intelligence_Types

extension Twilio.Intelligence.Path.V3.ControlPlane.Operator {
    public struct Version: Sendable {
        package let contract: TwilioIntelligenceContracts.API
        package let id: String
        package let version: Int64
    }
}

extension Twilio.Intelligence.Path.V3.ControlPlane.Operator {
    public func version(_ version: Int64) -> Twilio.Intelligence.Path.V3.ControlPlane.Operator.Version { .init(contract: contract, id: id, version: version) }
}

extension Twilio.Intelligence.Path.V3.ControlPlane.Operator.Version {
    public func get() async throws(Twilio.Intelligence.Failure) -> TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Versions.Reply.Get {
        try await self.contract.v3.controlPlane.operators.versions.get(id: self.id, version: self.version)
    }
}
