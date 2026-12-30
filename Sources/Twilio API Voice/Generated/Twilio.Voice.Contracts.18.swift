public import Coder
public import IETF_RFC_3986
public import Twilio_API_Voice_Types

extension Twilio.Voice.Path.V1 {
    public struct ByocTrunks: Sendable {
        package let contract: TwilioVoiceContracts.API
    }
}

extension Twilio.Voice.Path.V1 {
    public var byocTrunks: Twilio.Voice.Path.V1.ByocTrunks { .init(contract: contract) }
}

extension Twilio.Voice.Path.V1.ByocTrunks {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Voice.Failure) -> TwilioVoiceContracts.API.V1.ByocTrunks.Reply.List {
        try await self.contract.v1.byocTrunks.list(TwilioVoiceContracts.API.V1.ByocTrunks.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(
        friendlyName: String? = nil,
        voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        voiceMethod: TwilioVoiceContracts.API.V1.ByocTrunks.Request.Create.VoiceMethod? = nil,
        voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        voiceFallbackMethod: TwilioVoiceContracts.API.V1.ByocTrunks.Request.Create.VoiceFallbackMethod? = nil,
        statusCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        statusCallbackMethod: TwilioVoiceContracts.API.V1.ByocTrunks.Request.Create.StatusCallbackMethod? = nil,
        cnamLookupEnabled: Bool? = nil,
        connectionPolicySid: String? = nil,
        fromDomainSid: String? = nil
    ) async throws(Twilio.Voice.Failure) -> Twilio.Voice.ByocTrunk {
        try await self.contract.v1.byocTrunks.create(
            TwilioVoiceContracts.API.V1.ByocTrunks.Request.Create(
                friendlyName: friendlyName,
                voiceUrl: voiceUrl,
                voiceMethod: voiceMethod,
                voiceFallbackUrl: voiceFallbackUrl,
                voiceFallbackMethod: voiceFallbackMethod,
                statusCallbackUrl: statusCallbackUrl,
                statusCallbackMethod: statusCallbackMethod,
                cnamLookupEnabled: cnamLookupEnabled,
                connectionPolicySid: connectionPolicySid,
                fromDomainSid: fromDomainSid
            )
        )
    }
}
