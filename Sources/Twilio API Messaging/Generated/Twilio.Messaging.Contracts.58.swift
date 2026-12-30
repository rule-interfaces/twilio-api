public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V1.LinkShortening.Domain {
    public struct Certificate: Sendable {
        package let contract: TwilioMessagingContracts.API
        package let domainSid: String
    }
}

extension Twilio.Messaging.Path.V1.LinkShortening.Domain {
    public var certificate: Twilio.Messaging.Path.V1.LinkShortening.Domain.Certificate { .init(contract: contract, domainSid: domainSid) }
}

extension Twilio.Messaging.Path.V1.LinkShortening.Domain.Certificate {
    public func get() async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1DomainCertV4 { try await self.contract.v1.linkShortening.domains.certificate.get(domainSid: self.domainSid) }

    public func update(tlsCert: String) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1DomainCertV4 {
        try await self.contract.v1.linkShortening.domains.certificate.update(
            domainSid: self.domainSid,
            TwilioMessagingContracts.API.V1.LinkShortening.Domains.Certificate.Request.Update(tlsCert: tlsCert)
        ).body
    }

    public func delete() async throws(Twilio.Messaging.Failure) { try await self.contract.v1.linkShortening.domains.certificate.delete(domainSid: self.domainSid) }

    public func updateReply(tlsCert: String) async throws(Twilio.Messaging.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Twilio.Messaging.V1DomainCertV4> {
        try await self.contract.v1.linkShortening.domains.certificate.update(
            domainSid: self.domainSid,
            TwilioMessagingContracts.API.V1.LinkShortening.Domains.Certificate.Request.Update(tlsCert: tlsCert)
        )
    }
}
