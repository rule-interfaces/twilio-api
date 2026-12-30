public import Twilio_API_Intelligence_Types

extension Twilio.Intelligence.Path.V3.ControlPlane {
    public struct Configuration: Sendable {
        package let contract: TwilioIntelligenceContracts.API
        package let id: String
    }
}

extension Twilio.Intelligence.Path.V3.ControlPlane {
    public func configuration(_ id: String) -> Twilio.Intelligence.Path.V3.ControlPlane.Configuration { .init(contract: contract, id: id) }
}

extension Twilio.Intelligence.Path.V3.ControlPlane.Configuration {
    public func get() async throws(Twilio.Intelligence.Failure) -> TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations.Reply.Get {
        try await self.contract.v3.controlPlane.configurations.get(id: self.id)
    }

    public func update(
        displayName: String,
        rules: [Twilio.Intelligence.RuleUpdateRequestPayload],
        description: String? = nil
    ) async throws(Twilio.Intelligence.Failure) -> TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations.Reply.Update {
        try await self.contract.v3.controlPlane.configurations.update(
            id: self.id,
            TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations.Request.Update(displayName: displayName, rules: rules, description: description)
        )
    }

    public func delete() async throws(Twilio.Intelligence.Failure) { try await self.contract.v3.controlPlane.configurations.delete(id: self.id) }
}
