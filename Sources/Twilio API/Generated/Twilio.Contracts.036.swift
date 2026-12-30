public import Twilio
public import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account.SIP.Domain.Auth.Calls {
    public struct IpAccessControlListMappings: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let domainSid: String
    }
}

extension Twilio.Path.Account.SIP.Domain.Auth.Calls {
    public var ipAccessControlListMappings: Twilio.Path.Account.SIP.Domain.Auth.Calls.IpAccessControlListMappings { .init(contract: contract, accountSid: accountSid, domainSid: domainSid) }
}

extension Twilio.Path.Account.SIP.Domain.Auth.Calls.IpAccessControlListMappings {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Failure) -> TwilioContracts2.Accounts.SIP.Domains.Auth.Calls.IpAccessControlListMappings.Reply.List {
        try await self.contract.accounts.sip.domains.auth.calls.ipAccessControlListMappings.list(
            accountSid: self.accountSid,
            domainSid: self.domainSid,
            TwilioContracts2.Accounts.SIP.Domains.Auth.Calls.IpAccessControlListMappings.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(ipAccessControlListSid: String) async throws(Twilio.Failure) -> Twilio.SipDomainSipAuthCallsIpAccessControlListMapping {
        try await self.contract.accounts.sip.domains.auth.calls.ipAccessControlListMappings.create(
            accountSid: self.accountSid,
            domainSid: self.domainSid,
            TwilioContracts2.Accounts.SIP.Domains.Auth.Calls.IpAccessControlListMappings.Request.Create(ipAccessControlListSid: ipAccessControlListSid)
        )
    }
}
