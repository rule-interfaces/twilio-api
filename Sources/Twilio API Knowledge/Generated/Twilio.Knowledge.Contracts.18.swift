public import Twilio_API_Knowledge_Types

extension Twilio.Knowledge.Path.V1.KnowledgeStep {
    public struct Chunks: Sendable {
        package let contract: TwilioKnowledgeContracts.API
        package let id: String
    }
}

extension Twilio.Knowledge.Path.V1.KnowledgeStep {
    public var chunks: Twilio.Knowledge.Path.V1.KnowledgeStep.Chunks { .init(contract: contract, id: id) }
}

extension Twilio.Knowledge.Path.V1.KnowledgeStep.Chunks {
    public func list(pageSize: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Knowledge.Failure) -> TwilioKnowledgeContracts.API.V1.Knowledge.Chunks.Reply.List {
        try await self.contract.v1.knowledge.chunks.list(id: self.id, TwilioKnowledgeContracts.API.V1.Knowledge.Chunks.Request.ListQuery(pageSize: pageSize, pageToken: pageToken))
    }
}
