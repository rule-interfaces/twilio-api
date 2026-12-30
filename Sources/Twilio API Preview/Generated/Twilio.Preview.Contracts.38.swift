public import Coder
public import IETF_RFC_3986
public import Twilio_API_Preview_Types

extension Twilio.Preview.Path.Wireless {
    public struct Sim: Sendable {
        package let contract: TwilioPreviewContracts.API
        package let simSid: String
    }
}

extension Twilio.Preview.Path.Wireless {
    public func sim(_ simSid: String) -> Twilio.Preview.Path.Wireless.Sim { .init(contract: contract, simSid: simSid) }
}

extension Twilio.Preview.Path.Wireless.Sim {
    public func get() async throws(Twilio.Preview.Failure) -> Twilio.Preview.WirelessSim { try await self.contract.wireless.sims.get(simSid: self.simSid) }

    public func update(
        uniqueName: String? = nil,
        callbackMethod: String? = nil,
        callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        friendlyName: String? = nil,
        ratePlan: String? = nil,
        status: String? = nil,
        commandsCallbackMethod: TwilioPreviewContracts.API.Wireless.Sims.Request.Update.CommandsCallbackMethod? = nil,
        commandsCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        smsFallbackMethod: TwilioPreviewContracts.API.Wireless.Sims.Request.Update.SmsFallbackMethod? = nil,
        smsFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        smsMethod: TwilioPreviewContracts.API.Wireless.Sims.Request.Update.SmsMethod? = nil,
        smsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        voiceFallbackMethod: TwilioPreviewContracts.API.Wireless.Sims.Request.Update.VoiceFallbackMethod? = nil,
        voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        voiceMethod: TwilioPreviewContracts.API.Wireless.Sims.Request.Update.VoiceMethod? = nil,
        voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
    ) async throws(Twilio.Preview.Failure) -> Twilio.Preview.WirelessSim {
        try await self.contract.wireless.sims.update(
            simSid: self.simSid,
            TwilioPreviewContracts.API.Wireless.Sims.Request.Update(
                uniqueName: uniqueName,
                callbackMethod: callbackMethod,
                callbackUrl: callbackUrl,
                friendlyName: friendlyName,
                ratePlan: ratePlan,
                status: status,
                commandsCallbackMethod: commandsCallbackMethod,
                commandsCallbackUrl: commandsCallbackUrl,
                smsFallbackMethod: smsFallbackMethod,
                smsFallbackUrl: smsFallbackUrl,
                smsMethod: smsMethod,
                smsUrl: smsUrl,
                voiceFallbackMethod: voiceFallbackMethod,
                voiceFallbackUrl: voiceFallbackUrl,
                voiceMethod: voiceMethod,
                voiceUrl: voiceUrl
            )
        )
    }
}
