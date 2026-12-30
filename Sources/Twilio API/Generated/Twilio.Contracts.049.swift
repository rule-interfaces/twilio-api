public import Twilio
import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account.SIP {
    public struct IpAccessControlList: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let ipAccessControlListSid: String
    }
}

extension Twilio.Path.Account.SIP {
    public func ipAccessControlList(_ ipAccessControlListSid: String) -> Twilio.Path.Account.SIP.IpAccessControlList {
        .init(contract: contract, accountSid: accountSid, ipAccessControlListSid: ipAccessControlListSid)
    }
}

extension Twilio.Path.Account.SIP.IpAccessControlList {
    public func get() async throws(Twilio.Failure) -> Twilio.SipIpAccessControlList {
        try await self.contract.accounts.sip.ipAccessControlLists.get(accountSid: self.accountSid, ipAccessControlListSid: self.ipAccessControlListSid)
    }

    public func update(friendlyName: String) async throws(Twilio.Failure) -> Twilio.SipIpAccessControlList {
        try await self.contract.accounts.sip.ipAccessControlLists.update(
            accountSid: self.accountSid,
            ipAccessControlListSid: self.ipAccessControlListSid,
            TwilioContracts2.Accounts.SIP.IpAccessControlLists.Request.Update(friendlyName: friendlyName)
        )
    }

    public func delete() async throws(Twilio.Failure) {
        try await self.contract.accounts.sip.ipAccessControlLists.delete(accountSid: self.accountSid, ipAccessControlListSid: self.ipAccessControlListSid)
    }
}
