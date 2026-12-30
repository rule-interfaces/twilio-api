public import Twilio
public import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account.SIP.CredentialList {
    public struct Credentials: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let credentialListSid: String
    }
}

extension Twilio.Path.Account.SIP.CredentialList {
    public var credentials: Twilio.Path.Account.SIP.CredentialList.Credentials { .init(contract: contract, accountSid: accountSid, credentialListSid: credentialListSid) }
}

extension Twilio.Path.Account.SIP.CredentialList.Credentials {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Failure) -> TwilioContracts2.Accounts.SIP.CredentialLists.Credentials.Reply.List {
        try await self.contract.accounts.sip.credentialLists.credentials.list(
            accountSid: self.accountSid,
            credentialListSid: self.credentialListSid,
            TwilioContracts2.Accounts.SIP.CredentialLists.Credentials.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(username: String, password: String) async throws(Twilio.Failure) -> Twilio.SipCredentialListSipCredential {
        try await self.contract.accounts.sip.credentialLists.credentials.create(
            accountSid: self.accountSid,
            credentialListSid: self.credentialListSid,
            TwilioContracts2.Accounts.SIP.CredentialLists.Credentials.Request.Create(username: username, password: password)
        )
    }
}
