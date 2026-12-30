public import JSON
public import Twilio_API_Knowledge_Types

extension Twilio.Knowledge.Path.V1 {
    public struct KnowledgeStep: Sendable {
        package let contract: TwilioKnowledgeContracts.API
        package let id: String
    }
}

extension Twilio.Knowledge.Path.V1 {
    public func knowledge(_ id: String) -> Twilio.Knowledge.Path.V1.KnowledgeStep { .init(contract: contract, id: id) }
}

extension Twilio.Knowledge.Path.V1.KnowledgeStep {
    public func get() async throws(Twilio.Knowledge.Failure) -> Twilio.Knowledge.ServiceKnowledge { try await self.contract.v1.knowledge.get(id: self.id) }

    public func update(
        description: String? = nil,
        knowledgeSourceDetails: JSON? = nil,
        name: String? = nil,
        policy: Twilio.Knowledge.ServiceCreatePolicyRequest? = nil,
        type: String? = nil,
        embeddingModel: String? = nil
    ) async throws(Twilio.Knowledge.Failure) -> Twilio.Knowledge.ServiceKnowledge {
        try await self.contract.v1.knowledge.update(
            id: self.id,
            TwilioKnowledgeContracts.API.V1.Knowledge.Request.Update(
                description: description,
                knowledgeSourceDetails: knowledgeSourceDetails,
                name: name,
                policy: policy,
                type: type,
                embeddingModel: embeddingModel
            )
        )
    }

    public func delete() async throws(Twilio.Knowledge.Failure) { try await self.contract.v1.knowledge.delete(id: self.id) }
}
