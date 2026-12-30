public import Coder
public import IETF_RFC_3986
public import Twilio_API_Wireless_Types

extension Twilio.Wireless.Path.V1 {
    public struct Sim: Sendable {
        package let contract: TwilioWirelessContracts.API
        package let simSid: String
    }
}

extension Twilio.Wireless.Path.V1 {
    public func sim(_ simSid: String) -> Twilio.Wireless.Path.V1.Sim { .init(contract: contract, simSid: simSid) }
}

extension Twilio.Wireless.Path.V1.Sim {
    public func get() async throws(Twilio.Wireless.Failure) -> Twilio.Wireless.Sim { try await self.contract.v1.sims.get(simSid: self.simSid) }

    public func update(
        uniqueName: String? = nil,
        callbackMethod: TwilioWirelessContracts.API.V1.Sims.Request.Update.CallbackMethod? = nil,
        callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        friendlyName: String? = nil,
        ratePlan: String? = nil,
        status: TwilioWirelessContracts.API.V1.Sims.Request.Update.Status? = nil,
        commandsCallbackMethod: TwilioWirelessContracts.API.V1.Sims.Request.Update.CommandsCallbackMethod? = nil,
        commandsCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        smsFallbackMethod: TwilioWirelessContracts.API.V1.Sims.Request.Update.SmsFallbackMethod? = nil,
        smsFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        smsMethod: TwilioWirelessContracts.API.V1.Sims.Request.Update.SmsMethod? = nil,
        smsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        voiceFallbackMethod: TwilioWirelessContracts.API.V1.Sims.Request.Update.VoiceFallbackMethod? = nil,
        voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        voiceMethod: TwilioWirelessContracts.API.V1.Sims.Request.Update.VoiceMethod? = nil,
        voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        resetStatus: String? = nil,
        accountSid: String? = nil
    ) async throws(Twilio.Wireless.Failure) -> Twilio.Wireless.Sim {
        try await self.contract.v1.sims.update(
            simSid: self.simSid,
            TwilioWirelessContracts.API.V1.Sims.Request.Update(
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
                voiceUrl: voiceUrl,
                resetStatus: resetStatus,
                accountSid: accountSid
            )
        )
    }

    public func delete() async throws(Twilio.Wireless.Failure) { try await self.contract.v1.sims.delete(simSid: self.simSid) }
}
