public import JSON
public import Twilio_API_Knowledge_Types

extension Twilio.Knowledge.Path.V1 {
    public struct Knowledge: Sendable {
        package let contract: TwilioKnowledgeContracts.API
    }
}

extension Twilio.Knowledge.Path.V1 {
    public var knowledge: Twilio.Knowledge.Path.V1.Knowledge { .init(contract: contract) }
}

extension Twilio.Knowledge.Path.V1.Knowledge {
    public func list(
        page: Int64? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        tags: String? = nil
    ) async throws(Twilio.Knowledge.Failure) -> TwilioKnowledgeContracts.API.V1.Knowledge.Reply.List {
        try await self.contract.v1.knowledge.list(TwilioKnowledgeContracts.API.V1.Knowledge.Request.ListQuery(page: page, pageSize: pageSize, pageToken: pageToken, tags: tags))
    }

    public func create(
        name: String,
        type: String,
        description: String? = nil,
        knowledgeSourceDetails: JSON? = nil,
        policy: Twilio.Knowledge.ServiceCreatePolicyRequest? = nil,
        embeddingModel: String? = nil
    ) async throws(Twilio.Knowledge.Failure) -> Twilio.Knowledge.ServiceKnowledge {
        try await self.contract.v1.knowledge.create(
            TwilioKnowledgeContracts.API.V1.Knowledge.Request.Create(
                name: name,
                type: type,
                description: description,
                knowledgeSourceDetails: knowledgeSourceDetails,
                policy: policy,
                embeddingModel: embeddingModel
            )
        )
    }
}
