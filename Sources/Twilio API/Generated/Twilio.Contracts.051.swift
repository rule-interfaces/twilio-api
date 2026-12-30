public import Twilio
import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account.SIP.IpAccessControlList {
    public struct IpAddress: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let ipAccessControlListSid: String
        package let sid: String
    }
}

extension Twilio.Path.Account.SIP.IpAccessControlList {
    public func ipAddress(_ sid: String) -> Twilio.Path.Account.SIP.IpAccessControlList.IpAddress {
        .init(contract: contract, accountSid: accountSid, ipAccessControlListSid: ipAccessControlListSid, sid: sid)
    }
}

extension Twilio.Path.Account.SIP.IpAccessControlList.IpAddress {
    public func get() async throws(Twilio.Failure) -> Twilio.SipIpAccessControlListSipIpAddress {
        try await self.contract.accounts.sip.ipAccessControlLists.ipAddresses.get(accountSid: self.accountSid, ipAccessControlListSid: self.ipAccessControlListSid, sid: self.sid)
    }

    public func update(ipAddress: String? = nil, friendlyName: String? = nil, cidrPrefixLength: Int64? = nil) async throws(Twilio.Failure) -> Twilio.SipIpAccessControlListSipIpAddress {
        try await self.contract.accounts.sip.ipAccessControlLists.ipAddresses.update(
            accountSid: self.accountSid,
            ipAccessControlListSid: self.ipAccessControlListSid,
            sid: self.sid,
            TwilioContracts2.Accounts.SIP.IpAccessControlLists.IpAddresses.Request.Update(ipAddress: ipAddress, friendlyName: friendlyName, cidrPrefixLength: cidrPrefixLength)
        )
    }

    public func delete() async throws(Twilio.Failure) {
        try await self.contract.accounts.sip.ipAccessControlLists.ipAddresses.delete(accountSid: self.accountSid, ipAccessControlListSid: self.ipAccessControlListSid, sid: self.sid)
    }
}
