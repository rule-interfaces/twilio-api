public import Twilio
public import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account.SIP {
    public struct CredentialLists: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
    }
}

extension Twilio.Path.Account.SIP {
    public var credentialLists: Twilio.Path.Account.SIP.CredentialLists { .init(contract: contract, accountSid: accountSid) }
}

extension Twilio.Path.Account.SIP.CredentialLists {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Failure) -> TwilioContracts2.Accounts.SIP.CredentialLists.Reply.List {
        try await self.contract.accounts.sip.credentialLists.list(
            accountSid: self.accountSid,
            TwilioContracts2.Accounts.SIP.CredentialLists.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(friendlyName: String) async throws(Twilio.Failure) -> Twilio.SipCredentialList {
        try await self.contract.accounts.sip.credentialLists.create(accountSid: self.accountSid, TwilioContracts2.Accounts.SIP.CredentialLists.Request.Create(friendlyName: friendlyName))
    }
}
