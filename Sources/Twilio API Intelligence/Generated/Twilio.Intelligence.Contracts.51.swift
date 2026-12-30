public import Twilio_API_Intelligence_Types

extension Twilio.Intelligence.Path.V3.ControlPlane.Operator {
    public struct Versions: Sendable {
        package let contract: TwilioIntelligenceContracts.API
        package let id: String
    }
}

extension Twilio.Intelligence.Path.V3.ControlPlane.Operator {
    public var versions: Twilio.Intelligence.Path.V3.ControlPlane.Operator.Versions { .init(contract: contract, id: id) }
}

extension Twilio.Intelligence.Path.V3.ControlPlane.Operator.Versions {
    public func list(pageSize: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Intelligence.Failure) -> TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Versions.Reply.List {
        try await self.contract.v3.controlPlane.operators.versions.list(
            id: self.id,
            TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Versions.Request.ListQuery(pageSize: pageSize, pageToken: pageToken)
        )
    }
}
