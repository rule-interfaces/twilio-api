public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V1.LinkShortening.Domain {
    public struct ValidateDns: Sendable {
        package let contract: TwilioMessagingContracts.API
        package let domainSid: String
    }
}

extension Twilio.Messaging.Path.V1.LinkShortening.Domain {
    public var validateDns: Twilio.Messaging.Path.V1.LinkShortening.Domain.ValidateDns { .init(contract: contract, domainSid: domainSid) }
}

extension Twilio.Messaging.Path.V1.LinkShortening.Domain.ValidateDns {
    public func get() async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1DomainDnsValidation { try await self.contract.v1.linkShortening.domains.validateDns.get(domainSid: self.domainSid) }
}
