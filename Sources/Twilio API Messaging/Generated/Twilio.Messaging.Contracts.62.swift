public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V1.LinkShortening.Domain {
    public struct MessagingService: Sendable {
        package let contract: TwilioMessagingContracts.API
        package let domainSid: String
        package let messagingServiceSid: String
    }
}

extension Twilio.Messaging.Path.V1.LinkShortening.Domain {
    public func messagingService(_ messagingServiceSid: String) -> Twilio.Messaging.Path.V1.LinkShortening.Domain.MessagingService {
        .init(contract: contract, domainSid: domainSid, messagingServiceSid: messagingServiceSid)
    }
}

extension Twilio.Messaging.Path.V1.LinkShortening.Domain.MessagingService {
    public func create() async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1LinkshorteningMessagingService {
        try await self.contract.v1.linkShortening.domains.messagingServices.create(domainSid: self.domainSid, messagingServiceSid: self.messagingServiceSid)
    }

    public func delete() async throws(Twilio.Messaging.Failure) {
        try await self.contract.v1.linkShortening.domains.messagingServices.delete(domainSid: self.domainSid, messagingServiceSid: self.messagingServiceSid)
    }
}
