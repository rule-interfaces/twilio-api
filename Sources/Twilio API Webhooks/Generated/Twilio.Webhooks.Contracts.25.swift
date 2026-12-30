public import Twilio_API_Webhooks_Types

extension Twilio.Webhooks.Path.V1.Webhooks {
    public struct Operation: Sendable {
        package let contract: TwilioWebhooksContracts.API
        package let operationId: String
    }
}

extension Twilio.Webhooks.Path.V1.Webhooks {
    public func operation(_ operationId: String) -> Twilio.Webhooks.Path.V1.Webhooks.Operation { .init(contract: contract, operationId: operationId) }
}

extension Twilio.Webhooks.Path.V1.Webhooks.Operation {
    public func get() async throws(Twilio.Webhooks.Failure) -> Twilio.Webhooks.Operation { try await self.contract.v1.webhooks.operations.get(operationId: self.operationId) }
}
