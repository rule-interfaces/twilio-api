public import Twilio_API_Conversations_Contracts_2

extension Twilio.Conversations.Path.V2.ControlPlane {
    public struct Operation: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let id: String
    }
}

extension Twilio.Conversations.Path.V2.ControlPlane {
    public func operation(_ id: String) -> Twilio.Conversations.Path.V2.ControlPlane.Operation { .init(contract: contract, id: id) }
}

extension Twilio.Conversations.Path.V2.ControlPlane.Operation {
    public func get() async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.ControlPlane.Operations.Reply.Get {
        try await self.contract.v2.controlPlane.operations.get(id: self.id)
    }
}
