public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_3986
public import Twilio
public import Twilio_API_Contracts_1
public import Twilio_API_Types

extension Twilio.Path.Account.Call {
    public struct Recordings: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let callSid: String
    }
}

extension Twilio.Path.Account.Call {
    public var recordings: Twilio.Path.Account.Call.Recordings { .init(contract: contract, accountSid: accountSid, callSid: callSid) }
}

extension Twilio.Path.Account.Call.Recordings {
    public func list(
        dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        dateCreated2: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        dateCreated3: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Failure) -> TwilioContracts1.Accounts.Calls.Recordings.Reply.List {
        try await self.contract.accounts.calls.recordings.list(
            accountSid: self.accountSid,
            callSid: self.callSid,
            TwilioContracts1.Accounts.Calls.Recordings.Request.ListQuery(
                dateCreated: dateCreated,
                dateCreated2: dateCreated2,
                dateCreated3: dateCreated3,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        )
    }

    public func create(
        recordingStatusCallbackEvent: [String]? = nil,
        recordingStatusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        recordingStatusCallbackMethod: TwilioContracts1.Accounts.Calls.Recordings.Request.Create.RecordingStatusCallbackMethod? = nil,
        trim: String? = nil,
        recordingChannels: String? = nil,
        recordingTrack: String? = nil,
        recordingConfigurationId: String? = nil
    ) async throws(Twilio.Failure) -> Twilio.CallRecording {
        try await self.contract.accounts.calls.recordings.create(
            accountSid: self.accountSid,
            callSid: self.callSid,
            TwilioContracts1.Accounts.Calls.Recordings.Request.Create(
                recordingStatusCallbackEvent: recordingStatusCallbackEvent,
                recordingStatusCallback: recordingStatusCallback,
                recordingStatusCallbackMethod: recordingStatusCallbackMethod,
                trim: trim,
                recordingChannels: recordingChannels,
                recordingTrack: recordingTrack,
                recordingConfigurationId: recordingConfigurationId
            )
        ).body
    }

    public func createReply(
        recordingStatusCallbackEvent: [String]? = nil,
        recordingStatusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        recordingStatusCallbackMethod: TwilioContracts1.Accounts.Calls.Recordings.Request.Create.RecordingStatusCallbackMethod? = nil,
        trim: String? = nil,
        recordingChannels: String? = nil,
        recordingTrack: String? = nil,
        recordingConfigurationId: String? = nil
    ) async throws(Twilio.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Twilio.CallRecording> {
        try await self.contract.accounts.calls.recordings.create(
            accountSid: self.accountSid,
            callSid: self.callSid,
            TwilioContracts1.Accounts.Calls.Recordings.Request.Create(
                recordingStatusCallbackEvent: recordingStatusCallbackEvent,
                recordingStatusCallback: recordingStatusCallback,
                recordingStatusCallbackMethod: recordingStatusCallbackMethod,
                trim: trim,
                recordingChannels: recordingChannels,
                recordingTrack: recordingTrack,
                recordingConfigurationId: recordingConfigurationId
            )
        )
    }
}
