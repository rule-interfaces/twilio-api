public import Twilio
import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account.SIP.Domain.Auth.Registrations {
    public struct CredentialListMapping: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let domainSid: String
        package let sid: String
    }
}

extension Twilio.Path.Account.SIP.Domain.Auth.Registrations {
    public func credentialListMapping(_ sid: String) -> Twilio.Path.Account.SIP.Domain.Auth.Registrations.CredentialListMapping {
        .init(contract: contract, accountSid: accountSid, domainSid: domainSid, sid: sid)
    }
}

extension Twilio.Path.Account.SIP.Domain.Auth.Registrations.CredentialListMapping {
    public func get() async throws(Twilio.Failure) -> Twilio.SipDomainSipAuthRegistrationsCredentialListMapping {
        try await self.contract.accounts.sip.domains.auth.registrations.credentialListMappings.get(accountSid: self.accountSid, domainSid: self.domainSid, sid: self.sid)
    }

    public func delete() async throws(Twilio.Failure) {
        try await self.contract.accounts.sip.domains.auth.registrations.credentialListMappings.delete(accountSid: self.accountSid, domainSid: self.domainSid, sid: self.sid)
    }
}
