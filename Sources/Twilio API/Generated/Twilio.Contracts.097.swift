public import Coder
public import IETF_RFC_3986
public import Twilio
public import Twilio_API_Contracts_1
public import Twilio_API_Types

extension Twilio.Path.Account.Conference {
    public struct Participant: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let conferenceSid: String
        package let callSid: String
    }
}

extension Twilio.Path.Account.Conference {
    public func participant(_ callSid: String) -> Twilio.Path.Account.Conference.Participant { .init(contract: contract, accountSid: accountSid, conferenceSid: conferenceSid, callSid: callSid) }
}

extension Twilio.Path.Account.Conference.Participant {
    public func get() async throws(Twilio.Failure) -> Twilio.ConferenceParticipant {
        try await self.contract.accounts.conferences.participants.get(accountSid: self.accountSid, conferenceSid: self.conferenceSid, callSid: self.callSid)
    }

    public func update(
        muted: Bool? = nil,
        hold: Bool? = nil,
        holdUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        holdMethod: TwilioContracts1.Accounts.Conferences.Participants.Request.Update.HoldMethod? = nil,
        announceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        announceMethod: TwilioContracts1.Accounts.Conferences.Participants.Request.Update.AnnounceMethod? = nil,
        waitUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        waitMethod: TwilioContracts1.Accounts.Conferences.Participants.Request.Update.WaitMethod? = nil,
        beepOnExit: Bool? = nil,
        endConferenceOnExit: Bool? = nil,
        coaching: Bool? = nil,
        callSidToCoach: String? = nil
    ) async throws(Twilio.Failure) -> Twilio.ConferenceParticipant {
        try await self.contract.accounts.conferences.participants.update(
            accountSid: self.accountSid,
            conferenceSid: self.conferenceSid,
            callSid: self.callSid,
            TwilioContracts1.Accounts.Conferences.Participants.Request.Update(
                muted: muted,
                hold: hold,
                holdUrl: holdUrl,
                holdMethod: holdMethod,
                announceUrl: announceUrl,
                announceMethod: announceMethod,
                waitUrl: waitUrl,
                waitMethod: waitMethod,
                beepOnExit: beepOnExit,
                endConferenceOnExit: endConferenceOnExit,
                coaching: coaching,
                callSidToCoach: callSidToCoach
            )
        )
    }

    public func delete() async throws(Twilio.Failure) {
        try await self.contract.accounts.conferences.participants.delete(accountSid: self.accountSid, conferenceSid: self.conferenceSid, callSid: self.callSid)
    }
}
