public import Twilio
import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account.SIP.Domain {
    public struct CredentialListMapping: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let domainSid: String
        package let sid: String
    }
}

extension Twilio.Path.Account.SIP.Domain {
    public func credentialListMapping(_ sid: String) -> Twilio.Path.Account.SIP.Domain.CredentialListMapping { .init(contract: contract, accountSid: accountSid, domainSid: domainSid, sid: sid) }
}

extension Twilio.Path.Account.SIP.Domain.CredentialListMapping {
    public func get() async throws(Twilio.Failure) -> Twilio.SipDomainSipCredentialListMapping {
        try await self.contract.accounts.sip.domains.credentialListMappings.get(accountSid: self.accountSid, domainSid: self.domainSid, sid: self.sid)
    }

    public func delete() async throws(Twilio.Failure) {
        try await self.contract.accounts.sip.domains.credentialListMappings.delete(accountSid: self.accountSid, domainSid: self.domainSid, sid: self.sid)
    }
}
