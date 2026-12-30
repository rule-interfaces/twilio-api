public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V1.LinkShortening {
    public struct Domain: Sendable {
        package let contract: TwilioMessagingContracts.API
        package let domainSid: String
    }
}

extension Twilio.Messaging.Path.V1.LinkShortening {
    public func domain(_ domainSid: String) -> Twilio.Messaging.Path.V1.LinkShortening.Domain { .init(contract: contract, domainSid: domainSid) }
}

extension Twilio.Messaging.Path.V1.LinkShortening.Domain {
    public func requestManagedCert() async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1RequestManagedCert {
        try await self.contract.v1.linkShortening.domains.requestManagedCert(domainSid: self.domainSid).body
    }

    public func requestManagedCertReply() async throws(Twilio.Messaging.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Twilio.Messaging.V1RequestManagedCert> {
        try await self.contract.v1.linkShortening.domains.requestManagedCert(domainSid: self.domainSid)
    }
}
