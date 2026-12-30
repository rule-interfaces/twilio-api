public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V1.LinkShortening.MessagingServiceStep {
    public struct Domain: Sendable {
        package let contract: TwilioMessagingContracts.API
        package let messagingServiceSid: String
    }
}

extension Twilio.Messaging.Path.V1.LinkShortening.MessagingServiceStep {
    public var domain: Twilio.Messaging.Path.V1.LinkShortening.MessagingServiceStep.Domain { .init(contract: contract, messagingServiceSid: messagingServiceSid) }
}

extension Twilio.Messaging.Path.V1.LinkShortening.MessagingServiceStep.Domain {
    public func get() async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1LinkshorteningMessagingServiceDomainAssociation {
        try await self.contract.v1.linkShortening.messagingServices.domain.get(messagingServiceSid: self.messagingServiceSid)
    }
}
