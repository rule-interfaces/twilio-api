public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Memory_Types

extension Twilio.Memory.Path.V1.ControlPlane {
    public struct Operation: Sendable {
        package let contract: TwilioMemoryContracts.API
        package let operationId: String
    }
}

extension Twilio.Memory.Path.V1.ControlPlane {
    public func operation(_ operationId: String) -> Twilio.Memory.Path.V1.ControlPlane.Operation { .init(contract: contract, operationId: operationId) }
}

extension Twilio.Memory.Path.V1.ControlPlane.Operation {
    public func get() async throws(Twilio.Memory.Failure) -> Twilio.Memory.OperationStatus { try await self.contract.v1.controlPlane.operations.get(operationId: self.operationId).body }

    public func getReply() async throws(Twilio.Memory.Failure) -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.ControlPlane.Operations.Reply.GetHeaders, Twilio.Memory.OperationStatus> {
        try await self.contract.v1.controlPlane.operations.get(operationId: self.operationId)
    }
}
