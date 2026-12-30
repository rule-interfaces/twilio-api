public import Twilio
public import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account.SIP {
    public struct IpAccessControlLists: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
    }
}

extension Twilio.Path.Account.SIP {
    public var ipAccessControlLists: Twilio.Path.Account.SIP.IpAccessControlLists { .init(contract: contract, accountSid: accountSid) }
}

extension Twilio.Path.Account.SIP.IpAccessControlLists {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Failure) -> TwilioContracts2.Accounts.SIP.IpAccessControlLists.Reply.List {
        try await self.contract.accounts.sip.ipAccessControlLists.list(
            accountSid: self.accountSid,
            TwilioContracts2.Accounts.SIP.IpAccessControlLists.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(friendlyName: String) async throws(Twilio.Failure) -> Twilio.SipIpAccessControlList {
        try await self.contract.accounts.sip.ipAccessControlLists.create(accountSid: self.accountSid, TwilioContracts2.Accounts.SIP.IpAccessControlLists.Request.Create(friendlyName: friendlyName))
    }
}
