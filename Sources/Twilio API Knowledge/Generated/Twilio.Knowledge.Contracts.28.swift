public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Knowledge_Types

extension Twilio.Knowledge.Path.V2.KnowledgeBase {
    public struct KnowledgeStep: Sendable {
        package let contract: TwilioKnowledgeContracts.API
        package let kbId: String
        package let knowledgeId: String
    }
}

extension Twilio.Knowledge.Path.V2.KnowledgeBase {
    public func knowledge(_ knowledgeId: String) -> Twilio.Knowledge.Path.V2.KnowledgeBase.KnowledgeStep { .init(contract: contract, kbId: kbId, knowledgeId: knowledgeId) }
}

extension Twilio.Knowledge.Path.V2.KnowledgeBase.KnowledgeStep {
    public func get() async throws(Twilio.Knowledge.Failure) -> Twilio.Knowledge.Knowledge { try await self.contract.v2.knowledgeBases.knowledge.get(kbId: self.kbId, knowledgeId: self.knowledgeId) }

    public func update(
        name: String,
        refresh: Bool? = nil,
        description: String? = nil,
        source: Twilio.Knowledge.KnowledgeSourceTypes? = nil
    ) async throws(Twilio.Knowledge.Failure) -> TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Reply.UpdateReply {
        try await self.contract.v2.knowledgeBases.knowledge.update(
            kbId: self.kbId,
            knowledgeId: self.knowledgeId,
            TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Request.UpdateQuery(refresh: refresh),
            TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Request.Update(name: name, description: description, source: source)
        ).body
    }

    public func delete() async throws(Twilio.Knowledge.Failure) { try await self.contract.v2.knowledgeBases.knowledge.delete(kbId: self.kbId, knowledgeId: self.knowledgeId) }

    public func updateReply(
        name: String,
        refresh: Bool? = nil,
        description: String? = nil,
        source: Twilio.Knowledge.KnowledgeSourceTypes? = nil
    ) async throws(Twilio.Knowledge.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Reply.UpdateReply> {
        try await self.contract.v2.knowledgeBases.knowledge.update(
            kbId: self.kbId,
            knowledgeId: self.knowledgeId,
            TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Request.UpdateQuery(refresh: refresh),
            TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Request.Update(name: name, description: description, source: source)
        )
    }
}
