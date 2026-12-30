public import Twilio
import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account.SIP {
    public struct CredentialList: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let credentialListSid: String
    }
}

extension Twilio.Path.Account.SIP {
    public func credentialList(_ credentialListSid: String) -> Twilio.Path.Account.SIP.CredentialList { .init(contract: contract, accountSid: accountSid, credentialListSid: credentialListSid) }
}

extension Twilio.Path.Account.SIP.CredentialList {
    public func get() async throws(Twilio.Failure) -> Twilio.SipCredentialList {
        try await self.contract.accounts.sip.credentialLists.get(accountSid: self.accountSid, credentialListSid: self.credentialListSid)
    }

    public func update(friendlyName: String) async throws(Twilio.Failure) -> Twilio.SipCredentialList {
        try await self.contract.accounts.sip.credentialLists.update(
            accountSid: self.accountSid,
            credentialListSid: self.credentialListSid,
            TwilioContracts2.Accounts.SIP.CredentialLists.Request.Update(friendlyName: friendlyName)
        )
    }

    public func delete() async throws(Twilio.Failure) { try await self.contract.accounts.sip.credentialLists.delete(accountSid: self.accountSid, credentialListSid: self.credentialListSid) }
}
