public import Twilio_API_Knowledge_Types

extension Twilio.Knowledge.Path.V2.KnowledgeBase.KnowledgeStep {
    public struct Chunks: Sendable {
        package let contract: TwilioKnowledgeContracts.API
        package let kbId: String
        package let knowledgeId: String
    }
}

extension Twilio.Knowledge.Path.V2.KnowledgeBase.KnowledgeStep {
    public var chunks: Twilio.Knowledge.Path.V2.KnowledgeBase.KnowledgeStep.Chunks { .init(contract: contract, kbId: kbId, knowledgeId: knowledgeId) }
}

extension Twilio.Knowledge.Path.V2.KnowledgeBase.KnowledgeStep.Chunks {
    public func list(pageSize: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Knowledge.Failure) -> TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Chunks.Reply.List {
        try await self.contract.v2.knowledgeBases.knowledge.chunks.list(
            kbId: self.kbId,
            knowledgeId: self.knowledgeId,
            TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Chunks.Request.ListQuery(pageSize: pageSize, pageToken: pageToken)
        )
    }
}
