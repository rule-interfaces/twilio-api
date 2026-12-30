public import Twilio_API_Knowledge_Types

extension Twilio.Knowledge.Path.V1.KnowledgeStep {
    public struct Status: Sendable {
        package let contract: TwilioKnowledgeContracts.API
        package let id: String
    }
}

extension Twilio.Knowledge.Path.V1.KnowledgeStep {
    public var status: Twilio.Knowledge.Path.V1.KnowledgeStep.Status { .init(contract: contract, id: id) }
}

extension Twilio.Knowledge.Path.V1.KnowledgeStep.Status {
    public func get() async throws(Twilio.Knowledge.Failure) -> Twilio.Knowledge.ServiceKnowledgeStatus { try await self.contract.v1.knowledge.status.get(id: self.id) }
}
