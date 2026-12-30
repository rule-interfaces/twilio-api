public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V1.LinkShortening.MessagingServiceConfiguration {
    public struct DomainConfig: Sendable {
        package let contract: TwilioMessagingContracts.API
        package let messagingServiceSid: String
    }
}

extension Twilio.Messaging.Path.V1.LinkShortening.MessagingServiceConfiguration {
    public var domainConfig: Twilio.Messaging.Path.V1.LinkShortening.MessagingServiceConfiguration.DomainConfig { .init(contract: contract, messagingServiceSid: messagingServiceSid) }
}

extension Twilio.Messaging.Path.V1.LinkShortening.MessagingServiceConfiguration.DomainConfig {
    public func get() async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1DomainConfigMessagingService {
        try await self.contract.v1.linkShortening.messagingService.domainConfig.get(messagingServiceSid: self.messagingServiceSid)
    }
}
