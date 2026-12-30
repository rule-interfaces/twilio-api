public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Knowledge_Types

extension Twilio.Knowledge.Path.V2.ControlPlane {
    public struct KnowledgeBases: Sendable {
        package let contract: TwilioKnowledgeContracts.API
    }
}

extension Twilio.Knowledge.Path.V2.ControlPlane {
    public var knowledgeBases: Twilio.Knowledge.Path.V2.ControlPlane.KnowledgeBases { .init(contract: contract) }
}

extension Twilio.Knowledge.Path.V2.ControlPlane.KnowledgeBases {
    public func list(
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        orderBy: TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Request.ListQuery.OrderBy? = nil
    ) async throws(Twilio.Knowledge.Failure) -> Twilio.Knowledge.KnowledgeBaseList {
        try await self.contract.v2.controlPlane.knowledgeBases.list(
            TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, orderBy: orderBy)
        )
    }

    public func create(displayName: String, description: String? = nil) async throws(Twilio.Knowledge.Failure) -> TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply.Create {
        try await self.contract.v2.controlPlane.knowledgeBases.create(
            TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Request.Create(displayName: displayName, description: description)
        ).body
    }

    public func createReply(
        displayName: String,
        description: String? = nil
    ) async throws(Twilio.Knowledge.Failure)
        -> HTTP.Reply.Message<TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply.CreateHeaders, TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply.Create>
    {
        try await self.contract.v2.controlPlane.knowledgeBases.create(TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Request.Create(displayName: displayName, description: description))
    }
}
