public import Coder
public import IETF_RFC_3986
public import Twilio
public import Twilio_API_Contracts_1
public import Twilio_API_Types

extension Twilio.Path.Account.Conference {
    public struct Participants: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let conferenceSid: String
    }
}

extension Twilio.Path.Account.Conference {
    public var participants: Twilio.Path.Account.Conference.Participants { .init(contract: contract, accountSid: accountSid, conferenceSid: conferenceSid) }
}

extension Twilio.Path.Account.Conference.Participants {
    public func list(
        muted: Bool? = nil,
        hold: Bool? = nil,
        coaching: Bool? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Failure) -> TwilioContracts1.Accounts.Conferences.Participants.Reply.List {
        try await self.contract.accounts.conferences.participants.list(
            accountSid: self.accountSid,
            conferenceSid: self.conferenceSid,
            TwilioContracts1.Accounts.Conferences.Participants.Request.ListQuery(muted: muted, hold: hold, coaching: coaching, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        from: String,
        to: String,
        statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        statusCallbackMethod: TwilioContracts1.Accounts.Conferences.Participants.Request.Create.StatusCallbackMethod? = nil,
        statusCallbackEvent: [String]? = nil,
        label: String? = nil,
        timeout: Int64? = nil,
        record: Bool? = nil,
        muted: Bool? = nil,
        beep: String? = nil,
        startConferenceOnEnter: Bool? = nil,
        endConferenceOnExit: Bool? = nil,
        waitUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        waitMethod: TwilioContracts1.Accounts.Conferences.Participants.Request.Create.WaitMethod? = nil,
        earlyMedia: Bool? = nil,
        maxParticipants: Int64? = nil,
        conferenceRecord: String? = nil,
        conferenceTrim: String? = nil,
        conferenceStatusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        conferenceStatusCallbackMethod: TwilioContracts1.Accounts.Conferences.Participants.Request.Create.ConferenceStatusCallbackMethod? = nil,
        conferenceStatusCallbackEvent: [String]? = nil,
        recordingChannels: String? = nil,
        recordingStatusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        recordingStatusCallbackMethod: TwilioContracts1.Accounts.Conferences.Participants.Request.Create.RecordingStatusCallbackMethod? = nil,
        sipAuthUsername: String? = nil,
        sipAuthPassword: String? = nil,
        region: String? = nil,
        conferenceRecordingStatusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        conferenceRecordingStatusCallbackMethod: TwilioContracts1.Accounts.Conferences.Participants.Request.Create.ConferenceRecordingStatusCallbackMethod? = nil,
        recordingStatusCallbackEvent: [String]? = nil,
        conferenceRecordingStatusCallbackEvent: [String]? = nil,
        coaching: Bool? = nil,
        callSidToCoach: String? = nil,
        jitterBufferSize: String? = nil,
        byoc: String? = nil,
        callerId: String? = nil,
        callReason: String? = nil,
        recordingTrack: String? = nil,
        recordingConfigurationId: String? = nil,
        timeLimit: Int64? = nil,
        machineDetection: String? = nil,
        machineDetectionTimeout: Int64? = nil,
        machineDetectionSpeechThreshold: Int64? = nil,
        machineDetectionSpeechEndThreshold: Int64? = nil,
        machineDetectionSilenceTimeout: Int64? = nil,
        amdStatusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        amdStatusCallbackMethod: TwilioContracts1.Accounts.Conferences.Participants.Request.Create.AmdStatusCallbackMethod? = nil,
        trim: String? = nil,
        callToken: String? = nil,
        passports: String? = nil,
        clientNotificationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        callerDisplayName: String? = nil,
        emergencyCallerPosition: String? = nil,
        emergencyCallerLocation: String? = nil,
        emergencyName: String? = nil,
        emergencyAddress: String? = nil,
        emergencyZipCode: String? = nil,
        emergencyCity: String? = nil,
        emergencyState: String? = nil,
        emergencyCountry: String? = nil
    ) async throws(Twilio.Failure) -> Twilio.ConferenceParticipant {
        try await self.contract.accounts.conferences.participants.create(
            accountSid: self.accountSid,
            conferenceSid: self.conferenceSid,
            TwilioContracts1.Accounts.Conferences.Participants.Request.Create(
                from: from,
                to: to,
                statusCallback: statusCallback,
                statusCallbackMethod: statusCallbackMethod,
                statusCallbackEvent: statusCallbackEvent,
                label: label,
                timeout: timeout,
                record: record,
                muted: muted,
                beep: beep,
                startConferenceOnEnter: startConferenceOnEnter,
                endConferenceOnExit: endConferenceOnExit,
                waitUrl: waitUrl,
                waitMethod: waitMethod,
                earlyMedia: earlyMedia,
                maxParticipants: maxParticipants,
                conferenceRecord: conferenceRecord,
                conferenceTrim: conferenceTrim,
                conferenceStatusCallback: conferenceStatusCallback,
                conferenceStatusCallbackMethod: conferenceStatusCallbackMethod,
                conferenceStatusCallbackEvent: conferenceStatusCallbackEvent,
                recordingChannels: recordingChannels,
                recordingStatusCallback: recordingStatusCallback,
                recordingStatusCallbackMethod: recordingStatusCallbackMethod,
                sipAuthUsername: sipAuthUsername,
                sipAuthPassword: sipAuthPassword,
                region: region,
                conferenceRecordingStatusCallback: conferenceRecordingStatusCallback,
                conferenceRecordingStatusCallbackMethod: conferenceRecordingStatusCallbackMethod,
                recordingStatusCallbackEvent: recordingStatusCallbackEvent,
                conferenceRecordingStatusCallbackEvent: conferenceRecordingStatusCallbackEvent,
                coaching: coaching,
                callSidToCoach: callSidToCoach,
                jitterBufferSize: jitterBufferSize,
                byoc: byoc,
                callerId: callerId,
                callReason: callReason,
                recordingTrack: recordingTrack,
                recordingConfigurationId: recordingConfigurationId,
                timeLimit: timeLimit,
                machineDetection: machineDetection,
                machineDetectionTimeout: machineDetectionTimeout,
                machineDetectionSpeechThreshold: machineDetectionSpeechThreshold,
                machineDetectionSpeechEndThreshold: machineDetectionSpeechEndThreshold,
                machineDetectionSilenceTimeout: machineDetectionSilenceTimeout,
                amdStatusCallback: amdStatusCallback,
                amdStatusCallbackMethod: amdStatusCallbackMethod,
                trim: trim,
                callToken: callToken,
                passports: passports,
                clientNotificationUrl: clientNotificationUrl,
                callerDisplayName: callerDisplayName,
                emergencyCallerPosition: emergencyCallerPosition,
                emergencyCallerLocation: emergencyCallerLocation,
                emergencyName: emergencyName,
                emergencyAddress: emergencyAddress,
                emergencyZipCode: emergencyZipCode,
                emergencyCity: emergencyCity,
                emergencyState: emergencyState,
                emergencyCountry: emergencyCountry
            )
        )
    }
}
