public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3986
public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V1.LinkShortening.Domain {
    public struct Config: Sendable {
        package let contract: TwilioMessagingContracts.API
        package let domainSid: String
    }
}

extension Twilio.Messaging.Path.V1.LinkShortening.Domain {
    public var config: Twilio.Messaging.Path.V1.LinkShortening.Domain.Config { .init(contract: contract, domainSid: domainSid) }
}

extension Twilio.Messaging.Path.V1.LinkShortening.Domain.Config {
    public func get() async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1DomainConfig { try await self.contract.v1.linkShortening.domains.config.get(domainSid: self.domainSid) }

    public func update(
        fallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        continueOnFailure: Bool? = nil,
        disableHttps: Bool? = nil
    ) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1DomainConfig {
        try await self.contract.v1.linkShortening.domains.config.update(
            domainSid: self.domainSid,
            TwilioMessagingContracts.API.V1.LinkShortening.Domains.Config.Request.Update(
                fallbackUrl: fallbackUrl,
                callbackUrl: callbackUrl,
                continueOnFailure: continueOnFailure,
                disableHttps: disableHttps
            )
        ).body
    }

    public func updateReply(
        fallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        continueOnFailure: Bool? = nil,
        disableHttps: Bool? = nil
    ) async throws(Twilio.Messaging.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Twilio.Messaging.V1DomainConfig> {
        try await self.contract.v1.linkShortening.domains.config.update(
            domainSid: self.domainSid,
            TwilioMessagingContracts.API.V1.LinkShortening.Domains.Config.Request.Update(
                fallbackUrl: fallbackUrl,
                callbackUrl: callbackUrl,
                continueOnFailure: continueOnFailure,
                disableHttps: disableHttps
            )
        )
    }
}
