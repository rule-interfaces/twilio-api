public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import Twilio
public import Twilio_API_Contracts_1
public import Twilio_API_Types

extension Twilio.Path.Account {
    public struct Calls: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
    }
}

extension Twilio.Path.Account {
    public var calls: Twilio.Path.Account.Calls { .init(contract: contract, accountSid: accountSid) }
}

extension Twilio.Path.Account.Calls {
    public func list(
        to: String? = nil,
        from: String? = nil,
        parentCallSid: String? = nil,
        status: TwilioContracts1.Accounts.Calls.Request.ListQuery.Status? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        startTime2: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        startTime3: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime2: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime3: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Failure) -> TwilioContracts1.Accounts.Calls.Reply.List {
        try await self.contract.accounts.calls.list(
            accountSid: self.accountSid,
            TwilioContracts1.Accounts.Calls.Request.ListQuery(
                to: to,
                from: from,
                parentCallSid: parentCallSid,
                status: status,
                startTime: startTime,
                startTime2: startTime2,
                startTime3: startTime3,
                endTime: endTime,
                endTime2: endTime2,
                endTime3: endTime3,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        )
    }

    public func create(
        to: String,
        from: String,
        method: TwilioContracts1.Accounts.Calls.Request.Create.Method? = nil,
        fallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        fallbackMethod: TwilioContracts1.Accounts.Calls.Request.Create.FallbackMethod? = nil,
        statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        statusCallbackEvent: [String]? = nil,
        statusCallbackMethod: TwilioContracts1.Accounts.Calls.Request.Create.StatusCallbackMethod? = nil,
        sendDigits: String? = nil,
        timeout: Int64? = nil,
        record: Bool? = nil,
        recordingChannels: String? = nil,
        recordingStatusCallback: String? = nil,
        recordingStatusCallbackMethod: TwilioContracts1.Accounts.Calls.Request.Create.RecordingStatusCallbackMethod? = nil,
        recordingConfigurationId: String? = nil,
        sipAuthUsername: String? = nil,
        sipAuthPassword: String? = nil,
        machineDetection: String? = nil,
        machineDetectionTimeout: Int64? = nil,
        recordingStatusCallbackEvent: [String]? = nil,
        trim: String? = nil,
        callerId: String? = nil,
        callerDisplayName: String? = nil,
        machineDetectionSpeechThreshold: Int64? = nil,
        machineDetectionSpeechEndThreshold: Int64? = nil,
        machineDetectionSilenceTimeout: Int64? = nil,
        asyncAmd: String? = nil,
        asyncAmdStatusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        asyncAmdStatusCallbackMethod: TwilioContracts1.Accounts.Calls.Request.Create.AsyncAmdStatusCallbackMethod? = nil,
        passports: String? = nil,
        byoc: String? = nil,
        callReason: String? = nil,
        callToken: String? = nil,
        recordingTrack: String? = nil,
        timeLimit: Int64? = nil,
        clientNotificationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        twiml: String? = nil,
        applicationSid: String? = nil
    ) async throws(Twilio.Failure) -> Twilio.Call {
        try await self.contract.accounts.calls.create(
            accountSid: self.accountSid,
            TwilioContracts1.Accounts.Calls.Request.Create(
                to: to,
                from: from,
                method: method,
                fallbackUrl: fallbackUrl,
                fallbackMethod: fallbackMethod,
                statusCallback: statusCallback,
                statusCallbackEvent: statusCallbackEvent,
                statusCallbackMethod: statusCallbackMethod,
                sendDigits: sendDigits,
                timeout: timeout,
                record: record,
                recordingChannels: recordingChannels,
                recordingStatusCallback: recordingStatusCallback,
                recordingStatusCallbackMethod: recordingStatusCallbackMethod,
                recordingConfigurationId: recordingConfigurationId,
                sipAuthUsername: sipAuthUsername,
                sipAuthPassword: sipAuthPassword,
                machineDetection: machineDetection,
                machineDetectionTimeout: machineDetectionTimeout,
                recordingStatusCallbackEvent: recordingStatusCallbackEvent,
                trim: trim,
                callerId: callerId,
                callerDisplayName: callerDisplayName,
                machineDetectionSpeechThreshold: machineDetectionSpeechThreshold,
                machineDetectionSpeechEndThreshold: machineDetectionSpeechEndThreshold,
                machineDetectionSilenceTimeout: machineDetectionSilenceTimeout,
                asyncAmd: asyncAmd,
                asyncAmdStatusCallback: asyncAmdStatusCallback,
                asyncAmdStatusCallbackMethod: asyncAmdStatusCallbackMethod,
                passports: passports,
                byoc: byoc,
                callReason: callReason,
                callToken: callToken,
                recordingTrack: recordingTrack,
                timeLimit: timeLimit,
                clientNotificationUrl: clientNotificationUrl,
                url: url,
                twiml: twiml,
                applicationSid: applicationSid
            )
        )
    }
}
