public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V2.LinkShortening.Domain {
    public struct Certificate: Sendable {
        package let contract: TwilioMessagingContracts.API
        package let domainSid: String
    }
}

extension Twilio.Messaging.Path.V2.LinkShortening.Domain {
    public var certificate: Twilio.Messaging.Path.V2.LinkShortening.Domain.Certificate { .init(contract: contract, domainSid: domainSid) }
}

extension Twilio.Messaging.Path.V2.LinkShortening.Domain.Certificate {
    public func get() async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V2DomainCertV4 { try await self.contract.v2.linkShortening.domains.certificate.get(domainSid: self.domainSid) }
}
