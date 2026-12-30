public import Twilio
public import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account.SIP.IpAccessControlList {
    public struct IpAddresses: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let ipAccessControlListSid: String
    }
}

extension Twilio.Path.Account.SIP.IpAccessControlList {
    public var ipAddresses: Twilio.Path.Account.SIP.IpAccessControlList.IpAddresses { .init(contract: contract, accountSid: accountSid, ipAccessControlListSid: ipAccessControlListSid) }
}

extension Twilio.Path.Account.SIP.IpAccessControlList.IpAddresses {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Failure) -> TwilioContracts2.Accounts.SIP.IpAccessControlLists.IpAddresses.Reply.List {
        try await self.contract.accounts.sip.ipAccessControlLists.ipAddresses.list(
            accountSid: self.accountSid,
            ipAccessControlListSid: self.ipAccessControlListSid,
            TwilioContracts2.Accounts.SIP.IpAccessControlLists.IpAddresses.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(friendlyName: String, ipAddress: String, cidrPrefixLength: Int64? = nil) async throws(Twilio.Failure) -> Twilio.SipIpAccessControlListSipIpAddress {
        try await self.contract.accounts.sip.ipAccessControlLists.ipAddresses.create(
            accountSid: self.accountSid,
            ipAccessControlListSid: self.ipAccessControlListSid,
            TwilioContracts2.Accounts.SIP.IpAccessControlLists.IpAddresses.Request.Create(friendlyName: friendlyName, ipAddress: ipAddress, cidrPrefixLength: cidrPrefixLength)
        )
    }
}
