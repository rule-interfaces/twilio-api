public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V1.Services {
    public struct PreregisteredUsa2p: Sendable {
        package let contract: TwilioMessagingContracts.API
    }
}

extension Twilio.Messaging.Path.V1.Services {
    public var preregisteredUsa2p: Twilio.Messaging.Path.V1.Services.PreregisteredUsa2p { .init(contract: contract) }
}

extension Twilio.Messaging.Path.V1.Services.PreregisteredUsa2p {
    public func create(campaignId: String, messagingServiceSid: String, cnpMigration: Bool? = nil) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1ExternalCampaign {
        try await self.contract.v1.services.preregisteredUsa2p.create(
            TwilioMessagingContracts.API.V1.Services.PreregisteredUsa2p.Request.Create(campaignId: campaignId, messagingServiceSid: messagingServiceSid, cnpMigration: cnpMigration)
        )
    }
}
