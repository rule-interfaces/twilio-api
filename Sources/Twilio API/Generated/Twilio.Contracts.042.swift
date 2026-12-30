public import Twilio
public import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account.SIP.Domain {
    public struct CredentialListMappings: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let domainSid: String
    }
}

extension Twilio.Path.Account.SIP.Domain {
    public var credentialListMappings: Twilio.Path.Account.SIP.Domain.CredentialListMappings { .init(contract: contract, accountSid: accountSid, domainSid: domainSid) }
}

extension Twilio.Path.Account.SIP.Domain.CredentialListMappings {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Failure) -> TwilioContracts2.Accounts.SIP.Domains.CredentialListMappings.Reply.List {
        try await self.contract.accounts.sip.domains.credentialListMappings.list(
            accountSid: self.accountSid,
            domainSid: self.domainSid,
            TwilioContracts2.Accounts.SIP.Domains.CredentialListMappings.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(credentialListSid: String) async throws(Twilio.Failure) -> Twilio.SipDomainSipCredentialListMapping {
        try await self.contract.accounts.sip.domains.credentialListMappings.create(
            accountSid: self.accountSid,
            domainSid: self.domainSid,
            TwilioContracts2.Accounts.SIP.Domains.CredentialListMappings.Request.Create(credentialListSid: credentialListSid)
        )
    }
}
