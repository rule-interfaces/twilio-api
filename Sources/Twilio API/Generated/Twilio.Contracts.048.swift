public import Twilio
import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account.SIP.CredentialList {
    public struct Credential: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let credentialListSid: String
        package let sid: String
    }
}

extension Twilio.Path.Account.SIP.CredentialList {
    public func credential(_ sid: String) -> Twilio.Path.Account.SIP.CredentialList.Credential { .init(contract: contract, accountSid: accountSid, credentialListSid: credentialListSid, sid: sid) }
}

extension Twilio.Path.Account.SIP.CredentialList.Credential {
    public func get() async throws(Twilio.Failure) -> Twilio.SipCredentialListSipCredential {
        try await self.contract.accounts.sip.credentialLists.credentials.get(accountSid: self.accountSid, credentialListSid: self.credentialListSid, sid: self.sid)
    }

    public func update(password: String? = nil) async throws(Twilio.Failure) -> Twilio.SipCredentialListSipCredential {
        try await self.contract.accounts.sip.credentialLists.credentials.update(
            accountSid: self.accountSid,
            credentialListSid: self.credentialListSid,
            sid: self.sid,
            TwilioContracts2.Accounts.SIP.CredentialLists.Credentials.Request.Update(password: password)
        )
    }

    public func delete() async throws(Twilio.Failure) {
        try await self.contract.accounts.sip.credentialLists.credentials.delete(accountSid: self.accountSid, credentialListSid: self.credentialListSid, sid: self.sid)
    }
}
