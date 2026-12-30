public import Twilio_API_Knowledge_Types

extension Twilio.Knowledge.Path.V2 {
    public struct KnowledgeBase: Sendable {
        package let contract: TwilioKnowledgeContracts.API
        package let kbId: String
    }
}

extension Twilio.Knowledge.Path.V2 {
    public func knowledgeBase(_ kbId: String) -> Twilio.Knowledge.Path.V2.KnowledgeBase { .init(contract: contract, kbId: kbId) }
}

extension Twilio.Knowledge.Path.V2.KnowledgeBase {
    public func search(query: String, top: Int64, knowledgeIds: [String]? = nil) async throws(Twilio.Knowledge.Failure) -> TwilioKnowledgeContracts.API.V2.KnowledgeBases.Reply.Search {
        try await self.contract.v2.knowledgeBases.search(kbId: self.kbId, TwilioKnowledgeContracts.API.V2.KnowledgeBases.Request.Search(query: query, top: top, knowledgeIds: knowledgeIds))
    }
}
