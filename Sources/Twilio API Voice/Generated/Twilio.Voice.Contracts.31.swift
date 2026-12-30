public import Coder
public import IETF_RFC_3986
public import Twilio_API_Voice_Types

extension Twilio.Voice.Path.V1 {
    public struct ByocTrunk: Sendable {
        package let contract: TwilioVoiceContracts.API
        package let sid: String
    }
}

extension Twilio.Voice.Path.V1 {
    public func byocTrunk(_ sid: String) -> Twilio.Voice.Path.V1.ByocTrunk { .init(contract: contract, sid: sid) }
}

extension Twilio.Voice.Path.V1.ByocTrunk {
    public func get() async throws(Twilio.Voice.Failure) -> Twilio.Voice.ByocTrunk { try await self.contract.v1.byocTrunks.get(sid: self.sid) }

    public func update(
        friendlyName: String? = nil,
        voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        voiceMethod: TwilioVoiceContracts.API.V1.ByocTrunks.Request.Update.VoiceMethod? = nil,
        voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        voiceFallbackMethod: TwilioVoiceContracts.API.V1.ByocTrunks.Request.Update.VoiceFallbackMethod? = nil,
        statusCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        statusCallbackMethod: TwilioVoiceContracts.API.V1.ByocTrunks.Request.Update.StatusCallbackMethod? = nil,
        cnamLookupEnabled: Bool? = nil,
        connectionPolicySid: String? = nil,
        fromDomainSid: String? = nil
    ) async throws(Twilio.Voice.Failure) -> Twilio.Voice.ByocTrunk {
        try await self.contract.v1.byocTrunks.update(
            sid: self.sid,
            TwilioVoiceContracts.API.V1.ByocTrunks.Request.Update(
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

    public func delete() async throws(Twilio.Voice.Failure) { try await self.contract.v1.byocTrunks.delete(sid: self.sid) }
}
