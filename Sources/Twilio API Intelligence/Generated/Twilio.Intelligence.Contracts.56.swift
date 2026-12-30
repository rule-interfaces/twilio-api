public import Twilio_API_Intelligence_Types

extension Twilio.Intelligence.Path.V3 {
    public struct OperatorResult: Sendable {
        package let contract: TwilioIntelligenceContracts.API
        package let operatorResultId: String
    }
}

extension Twilio.Intelligence.Path.V3 {
    public func operatorResult(_ operatorResultId: String) -> Twilio.Intelligence.Path.V3.OperatorResult { .init(contract: contract, operatorResultId: operatorResultId) }
}

extension Twilio.Intelligence.Path.V3.OperatorResult {
    public func get() async throws(Twilio.Intelligence.Failure) -> Twilio.Intelligence.OperatorResultsResponseV1 {
        try await self.contract.v3.operatorResults.get(operatorResultId: self.operatorResultId)
    }

    public func delete() async throws(Twilio.Intelligence.Failure) { try await self.contract.v3.operatorResults.delete(operatorResultId: self.operatorResultId) }
}
