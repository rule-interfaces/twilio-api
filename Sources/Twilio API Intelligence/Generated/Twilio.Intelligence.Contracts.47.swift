public import Twilio_API_Intelligence_Types

extension Twilio.Intelligence.Path.V3.ControlPlane {
    public struct Configurations: Sendable {
        package let contract: TwilioIntelligenceContracts.API
    }
}

extension Twilio.Intelligence.Path.V3.ControlPlane {
    public var configurations: Twilio.Intelligence.Path.V3.ControlPlane.Configurations { .init(contract: contract) }
}

extension Twilio.Intelligence.Path.V3.ControlPlane.Configurations {
    public func list(pageSize: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Intelligence.Failure) -> TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations.Reply.List {
        try await self.contract.v3.controlPlane.configurations.list(TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations.Request.ListQuery(pageSize: pageSize, pageToken: pageToken))
    }

    public func create(
        displayName: String,
        rules: [Twilio.Intelligence.RuleCreationRequestPayload],
        description: String? = nil
    ) async throws(Twilio.Intelligence.Failure) -> TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations.Reply.Create {
        try await self.contract.v3.controlPlane.configurations.create(
            TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations.Request.Create(displayName: displayName, rules: rules, description: description)
        )
    }
}
