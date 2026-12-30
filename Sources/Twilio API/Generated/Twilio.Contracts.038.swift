public import Twilio
import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account.SIP.Domain.Auth.Calls {
    public struct IpAccessControlListMapping: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let domainSid: String
        package let sid: String
    }
}

extension Twilio.Path.Account.SIP.Domain.Auth.Calls {
    public func ipAccessControlListMapping(_ sid: String) -> Twilio.Path.Account.SIP.Domain.Auth.Calls.IpAccessControlListMapping {
        .init(contract: contract, accountSid: accountSid, domainSid: domainSid, sid: sid)
    }
}

extension Twilio.Path.Account.SIP.Domain.Auth.Calls.IpAccessControlListMapping {
    public func get() async throws(Twilio.Failure) -> Twilio.SipDomainSipAuthCallsIpAccessControlListMapping {
        try await self.contract.accounts.sip.domains.auth.calls.ipAccessControlListMappings.get(accountSid: self.accountSid, domainSid: self.domainSid, sid: self.sid)
    }

    public func delete() async throws(Twilio.Failure) {
        try await self.contract.accounts.sip.domains.auth.calls.ipAccessControlListMappings.delete(accountSid: self.accountSid, domainSid: self.domainSid, sid: self.sid)
    }
}
