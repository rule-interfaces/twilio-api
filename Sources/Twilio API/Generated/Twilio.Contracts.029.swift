public import Coder
public import IETF_RFC_3986
public import Twilio
public import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account.SIP {
    public struct Domains: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
    }
}

extension Twilio.Path.Account.SIP {
    public var domains: Twilio.Path.Account.SIP.Domains { .init(contract: contract, accountSid: accountSid) }
}

extension Twilio.Path.Account.SIP.Domains {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Failure) -> TwilioContracts2.Accounts.SIP.Domains.Reply.List {
        try await self.contract.accounts.sip.domains.list(accountSid: self.accountSid, TwilioContracts2.Accounts.SIP.Domains.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(
        domainName: String,
        friendlyName: String? = nil,
        voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        voiceMethod: TwilioContracts2.Accounts.SIP.Domains.Request.Create.VoiceMethod? = nil,
        voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        voiceFallbackMethod: TwilioContracts2.Accounts.SIP.Domains.Request.Create.VoiceFallbackMethod? = nil,
        voiceStatusCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        voiceStatusCallbackMethod: TwilioContracts2.Accounts.SIP.Domains.Request.Create.VoiceStatusCallbackMethod? = nil,
        sipRegistration: Bool? = nil,
        emergencyCallingEnabled: Bool? = nil,
        secure: Bool? = nil,
        byocTrunkSid: String? = nil,
        emergencyCallerSid: String? = nil
    ) async throws(Twilio.Failure) -> Twilio.SipDomain {
        try await self.contract.accounts.sip.domains.create(
            accountSid: self.accountSid,
            TwilioContracts2.Accounts.SIP.Domains.Request.Create(
                domainName: domainName,
                friendlyName: friendlyName,
                voiceUrl: voiceUrl,
                voiceMethod: voiceMethod,
                voiceFallbackUrl: voiceFallbackUrl,
                voiceFallbackMethod: voiceFallbackMethod,
                voiceStatusCallbackUrl: voiceStatusCallbackUrl,
                voiceStatusCallbackMethod: voiceStatusCallbackMethod,
                sipRegistration: sipRegistration,
                emergencyCallingEnabled: emergencyCallingEnabled,
                secure: secure,
                byocTrunkSid: byocTrunkSid,
                emergencyCallerSid: emergencyCallerSid
            )
        )
    }
}
