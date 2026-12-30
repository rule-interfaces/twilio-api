public import Coder
public import IETF_RFC_3986
public import Twilio
public import Twilio_API_Contracts_1
public import Twilio_API_Types

extension Twilio.Path.Account.Call {
    public struct Transcriptions: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let callSid: String
    }
}

extension Twilio.Path.Account.Call {
    public var transcriptions: Twilio.Path.Account.Call.Transcriptions { .init(contract: contract, accountSid: accountSid, callSid: callSid) }
}

extension Twilio.Path.Account.Call.Transcriptions {
    public func create(
        name: String? = nil,
        track: TwilioContracts1.Accounts.Calls.Transcriptions.Request.Create.Track? = nil,
        statusCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        statusCallbackMethod: TwilioContracts1.Accounts.Calls.Transcriptions.Request.Create.StatusCallbackMethod? = nil,
        inboundTrackLabel: String? = nil,
        outboundTrackLabel: String? = nil,
        partialResults: Bool? = nil,
        languageCode: String? = nil,
        transcriptionEngine: String? = nil,
        profanityFilter: Bool? = nil,
        speechModel: String? = nil,
        hints: String? = nil,
        enableAutomaticPunctuation: Bool? = nil,
        intelligenceService: String? = nil,
        conversationConfiguration: String? = nil,
        conversationId: String? = nil,
        transcriptionConfigurationId: String? = nil,
        enableProviderData: Bool? = nil
    ) async throws(Twilio.Failure) -> Twilio.CallRealtimeTranscription {
        try await self.contract.accounts.calls.transcriptions.create(
            accountSid: self.accountSid,
            callSid: self.callSid,
            TwilioContracts1.Accounts.Calls.Transcriptions.Request.Create(
                name: name,
                track: track,
                statusCallbackUrl: statusCallbackUrl,
                statusCallbackMethod: statusCallbackMethod,
                inboundTrackLabel: inboundTrackLabel,
                outboundTrackLabel: outboundTrackLabel,
                partialResults: partialResults,
                languageCode: languageCode,
                transcriptionEngine: transcriptionEngine,
                profanityFilter: profanityFilter,
                speechModel: speechModel,
                hints: hints,
                enableAutomaticPunctuation: enableAutomaticPunctuation,
                intelligenceService: intelligenceService,
                conversationConfiguration: conversationConfiguration,
                conversationId: conversationId,
                transcriptionConfigurationId: transcriptionConfigurationId,
                enableProviderData: enableProviderData
            )
        )
    }
}
