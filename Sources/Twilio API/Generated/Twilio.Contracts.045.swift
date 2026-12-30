public import Twilio
import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account.SIP.Domain {
    public struct IpAccessControlListMapping: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let domainSid: String
        package let sid: String
    }
}

extension Twilio.Path.Account.SIP.Domain {
    public func ipAccessControlListMapping(_ sid: String) -> Twilio.Path.Account.SIP.Domain.IpAccessControlListMapping {
        .init(contract: contract, accountSid: accountSid, domainSid: domainSid, sid: sid)
    }
}

extension Twilio.Path.Account.SIP.Domain.IpAccessControlListMapping {
    public func get() async throws(Twilio.Failure) -> Twilio.SipDomainSipIpAccessControlListMapping {
        try await self.contract.accounts.sip.domains.ipAccessControlListMappings.get(accountSid: self.accountSid, domainSid: self.domainSid, sid: self.sid)
    }

    public func delete() async throws(Twilio.Failure) {
        try await self.contract.accounts.sip.domains.ipAccessControlListMappings.delete(accountSid: self.accountSid, domainSid: self.domainSid, sid: self.sid)
    }
}
