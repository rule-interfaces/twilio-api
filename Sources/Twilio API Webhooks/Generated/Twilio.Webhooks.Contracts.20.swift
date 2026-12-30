public import Twilio_API_Webhooks_Types

extension Twilio.Webhooks.Path.V1.Webhooks {
    public struct EdgeZones: Sendable {
        package let contract: TwilioWebhooksContracts.API
    }
}

extension Twilio.Webhooks.Path.V1.Webhooks {
    public var edgeZones: Twilio.Webhooks.Path.V1.Webhooks.EdgeZones { .init(contract: contract) }
}

extension Twilio.Webhooks.Path.V1.Webhooks.EdgeZones {
    public func list(pageSize: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Webhooks.Failure) -> Twilio.Webhooks.EdgeZonesList {
        try await self.contract.v1.webhooks.edgeZones.list(TwilioWebhooksContracts.API.V1.Webhooks.EdgeZones.Request.ListQuery(pageSize: pageSize, pageToken: pageToken))
    }
}
