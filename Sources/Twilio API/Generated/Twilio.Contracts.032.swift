public import Coder
public import IETF_RFC_3986
public import Twilio
public import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account.SIP {
    public struct Domain: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let domainSid: String
    }
}

extension Twilio.Path.Account.SIP {
    public func domain(_ domainSid: String) -> Twilio.Path.Account.SIP.Domain { .init(contract: contract, accountSid: accountSid, domainSid: domainSid) }
}

extension Twilio.Path.Account.SIP.Domain {
    public func get() async throws(Twilio.Failure) -> Twilio.SipDomain { try await self.contract.accounts.sip.domains.get(accountSid: self.accountSid, domainSid: self.domainSid) }

    public func update(
        friendlyName: String? = nil,
        voiceFallbackMethod: TwilioContracts2.Accounts.SIP.Domains.Request.Update.VoiceFallbackMethod? = nil,
        voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        voiceMethod: TwilioContracts2.Accounts.SIP.Domains.Request.Update.VoiceMethod? = nil,
        voiceStatusCallbackMethod: TwilioContracts2.Accounts.SIP.Domains.Request.Update.VoiceStatusCallbackMethod? = nil,
        voiceStatusCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        sipRegistration: Bool? = nil,
        domainName: String? = nil,
        emergencyCallingEnabled: Bool? = nil,
        secure: Bool? = nil,
        byocTrunkSid: String? = nil,
        emergencyCallerSid: String? = nil
    ) async throws(Twilio.Failure) -> Twilio.SipDomain {
        try await self.contract.accounts.sip.domains.update(
            accountSid: self.accountSid,
            domainSid: self.domainSid,
            TwilioContracts2.Accounts.SIP.Domains.Request.Update(
                friendlyName: friendlyName,
                voiceFallbackMethod: voiceFallbackMethod,
                voiceFallbackUrl: voiceFallbackUrl,
                voiceMethod: voiceMethod,
                voiceStatusCallbackMethod: voiceStatusCallbackMethod,
                voiceStatusCallbackUrl: voiceStatusCallbackUrl,
                voiceUrl: voiceUrl,
                sipRegistration: sipRegistration,
                domainName: domainName,
                emergencyCallingEnabled: emergencyCallingEnabled,
                secure: secure,
                byocTrunkSid: byocTrunkSid,
                emergencyCallerSid: emergencyCallerSid
            )
        )
    }

    public func delete() async throws(Twilio.Failure) { try await self.contract.accounts.sip.domains.delete(accountSid: self.accountSid, domainSid: self.domainSid) }
}
