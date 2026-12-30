public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Knowledge_Types

extension Twilio.Knowledge.Path.V2.ControlPlane {
    public struct Operation: Sendable {
        package let contract: TwilioKnowledgeContracts.API
        package let operationId: String
    }
}

extension Twilio.Knowledge.Path.V2.ControlPlane {
    public func operation(_ operationId: String) -> Twilio.Knowledge.Path.V2.ControlPlane.Operation { .init(contract: contract, operationId: operationId) }
}

extension Twilio.Knowledge.Path.V2.ControlPlane.Operation {
    public func get() async throws(Twilio.Knowledge.Failure) -> Twilio.Knowledge.OperationStatus { try await self.contract.v2.controlPlane.operations.get(operationId: self.operationId).body }

    public func getReply() async throws(Twilio.Knowledge.Failure) -> HTTP.Reply.Message<TwilioKnowledgeContracts.API.V2.ControlPlane.Operations.Reply.GetHeaders, Twilio.Knowledge.OperationStatus> {
        try await self.contract.v2.controlPlane.operations.get(operationId: self.operationId)
    }
}
