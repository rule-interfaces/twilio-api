public import Twilio_API_Knowledge_Types

extension Twilio.Knowledge.Path.V2.KnowledgeBase {
    public struct Knowledge: Sendable {
        package let contract: TwilioKnowledgeContracts.API
        package let kbId: String
    }
}

extension Twilio.Knowledge.Path.V2.KnowledgeBase {
    public var knowledge: Twilio.Knowledge.Path.V2.KnowledgeBase.Knowledge { .init(contract: contract, kbId: kbId) }
}

extension Twilio.Knowledge.Path.V2.KnowledgeBase.Knowledge {
    public func list(
        page: Int64? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Knowledge.Failure) -> TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Reply.List {
        try await self.contract.v2.knowledgeBases.knowledge.list(
            kbId: self.kbId,
            TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Request.ListQuery(page: page, pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(name: String, description: String? = nil, source: Twilio.Knowledge.KnowledgeSourceTypes? = nil) async throws(Twilio.Knowledge.Failure) -> Twilio.Knowledge.Knowledge {
        try await self.contract.v2.knowledgeBases.knowledge.create(
            kbId: self.kbId,
            TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Request.Create(name: name, description: description, source: source)
        )
    }
}
