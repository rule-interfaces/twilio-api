public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Knowledge_Types

extension Twilio.Knowledge.Path.V2.ControlPlane {
    public struct KnowledgeBase: Sendable {
        package let contract: TwilioKnowledgeContracts.API
        package let kbId: String
    }
}

extension Twilio.Knowledge.Path.V2.ControlPlane {
    public func knowledgeBase(_ kbId: String) -> Twilio.Knowledge.Path.V2.ControlPlane.KnowledgeBase { .init(contract: contract, kbId: kbId) }
}

extension Twilio.Knowledge.Path.V2.ControlPlane.KnowledgeBase {
    public func get() async throws(Twilio.Knowledge.Failure) -> Twilio.Knowledge.KnowledgeBase { try await self.contract.v2.controlPlane.knowledgeBases.get(kbId: self.kbId).body }

    public func update(
        displayName: String? = nil,
        description: String? = nil,
        ifMatch: String? = nil
    ) async throws(Twilio.Knowledge.Failure) -> TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply.Update {
        try await self.contract.v2.controlPlane.knowledgeBases.update(
            kbId: self.kbId,
            TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Request.UpdateHeaders(ifMatch: ifMatch),
            TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Request.Update(displayName: displayName, description: description)
        ).body
    }

    public func delete() async throws(Twilio.Knowledge.Failure) -> TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply.Delete {
        try await self.contract.v2.controlPlane.knowledgeBases.delete(kbId: self.kbId).body
    }

    public func getReply() async throws(Twilio.Knowledge.Failure) -> HTTP.Reply.Message<TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply.GetHeaders, Twilio.Knowledge.KnowledgeBase> {
        try await self.contract.v2.controlPlane.knowledgeBases.get(kbId: self.kbId)
    }

    public func updateReply(
        displayName: String? = nil,
        description: String? = nil,
        ifMatch: String? = nil
    ) async throws(Twilio.Knowledge.Failure)
        -> HTTP.Reply.Message<TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply.UpdateHeaders, TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply.Update>
    {
        try await self.contract.v2.controlPlane.knowledgeBases.update(
            kbId: self.kbId,
            TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Request.UpdateHeaders(ifMatch: ifMatch),
            TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Request.Update(displayName: displayName, description: description)
        )
    }

    public func deleteReply() async throws(Twilio.Knowledge.Failure)
        -> HTTP.Reply.Message<TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply.DeleteHeaders, TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply.Delete>
    {
        try await self.contract.v2.controlPlane.knowledgeBases.delete(kbId: self.kbId)
    }
}
