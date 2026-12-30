public import Twilio
public import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account.SIP.Domain.Auth.Calls {
    public struct CredentialListMappings: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let domainSid: String
    }
}

extension Twilio.Path.Account.SIP.Domain.Auth.Calls {
    public var credentialListMappings: Twilio.Path.Account.SIP.Domain.Auth.Calls.CredentialListMappings { .init(contract: contract, accountSid: accountSid, domainSid: domainSid) }
}

extension Twilio.Path.Account.SIP.Domain.Auth.Calls.CredentialListMappings {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Failure) -> TwilioContracts2.Accounts.SIP.Domains.Auth.Calls.CredentialListMappings.Reply.List {
        try await self.contract.accounts.sip.domains.auth.calls.credentialListMappings.list(
            accountSid: self.accountSid,
            domainSid: self.domainSid,
            TwilioContracts2.Accounts.SIP.Domains.Auth.Calls.CredentialListMappings.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(credentialListSid: String) async throws(Twilio.Failure) -> Twilio.SipDomainSipAuthCallsCredentialListMapping {
        try await self.contract.accounts.sip.domains.auth.calls.credentialListMappings.create(
            accountSid: self.accountSid,
            domainSid: self.domainSid,
            TwilioContracts2.Accounts.SIP.Domains.Auth.Calls.CredentialListMappings.Request.Create(credentialListSid: credentialListSid)
        )
    }
}
