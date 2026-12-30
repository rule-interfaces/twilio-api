public import Twilio_API_Webhooks_Types

extension Twilio.Webhooks.Path.V1.Webhooks {
    public struct Operations: Sendable {
        package let contract: TwilioWebhooksContracts.API
    }
}

extension Twilio.Webhooks.Path.V1.Webhooks {
    public var operations: Twilio.Webhooks.Path.V1.Webhooks.Operations { .init(contract: contract) }
}

extension Twilio.Webhooks.Path.V1.Webhooks.Operations {
    public func list(
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        status: TwilioWebhooksContracts.API.V1.Webhooks.Operations.Request.ListQuery.Status? = nil,
        resourceId: String? = nil
    ) async throws(Twilio.Webhooks.Failure) -> Twilio.Webhooks.OperationsList {
        try await self.contract.v1.webhooks.operations.list(
            TwilioWebhooksContracts.API.V1.Webhooks.Operations.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, status: status, resourceId: resourceId)
        )
    }
}
