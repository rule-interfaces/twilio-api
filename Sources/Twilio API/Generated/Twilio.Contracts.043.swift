public import Twilio
public import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account.SIP.Domain {
    public struct IpAccessControlListMappings: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let domainSid: String
    }
}

extension Twilio.Path.Account.SIP.Domain {
    public var ipAccessControlListMappings: Twilio.Path.Account.SIP.Domain.IpAccessControlListMappings { .init(contract: contract, accountSid: accountSid, domainSid: domainSid) }
}

extension Twilio.Path.Account.SIP.Domain.IpAccessControlListMappings {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Failure) -> TwilioContracts2.Accounts.SIP.Domains.IpAccessControlListMappings.Reply.List {
        try await self.contract.accounts.sip.domains.ipAccessControlListMappings.list(
            accountSid: self.accountSid,
            domainSid: self.domainSid,
            TwilioContracts2.Accounts.SIP.Domains.IpAccessControlListMappings.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(ipAccessControlListSid: String) async throws(Twilio.Failure) -> Twilio.SipDomainSipIpAccessControlListMapping {
        try await self.contract.accounts.sip.domains.ipAccessControlListMappings.create(
            accountSid: self.accountSid,
            domainSid: self.domainSid,
            TwilioContracts2.Accounts.SIP.Domains.IpAccessControlListMappings.Request.Create(ipAccessControlListSid: ipAccessControlListSid)
        )
    }
}
