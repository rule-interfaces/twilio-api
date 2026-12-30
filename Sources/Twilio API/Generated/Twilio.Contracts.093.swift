public import Coder
public import IETF_RFC_3986
public import Twilio
public import Twilio_API_Contracts_1
public import Twilio_API_Types

extension Twilio.Path.Account {
    public struct Conference: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let conferenceSid: String
    }
}

extension Twilio.Path.Account {
    public func conference(_ conferenceSid: String) -> Twilio.Path.Account.Conference { .init(contract: contract, accountSid: accountSid, conferenceSid: conferenceSid) }
}

extension Twilio.Path.Account.Conference {
    public func get() async throws(Twilio.Failure) -> Twilio.Conference { try await self.contract.accounts.conferences.get(accountSid: self.accountSid, conferenceSid: self.conferenceSid) }

    public func update(
        status: String? = nil,
        announceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        announceMethod: TwilioContracts1.Accounts.Conferences.Request.Update.AnnounceMethod? = nil
    ) async throws(Twilio.Failure) -> Twilio.Conference {
        try await self.contract.accounts.conferences.update(
            accountSid: self.accountSid,
            conferenceSid: self.conferenceSid,
            TwilioContracts1.Accounts.Conferences.Request.Update(status: status, announceUrl: announceUrl, announceMethod: announceMethod)
        )
    }
}
