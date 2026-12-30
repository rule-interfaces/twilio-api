public import Coder
public import IETF_RFC_3986
public import Twilio
public import Twilio_API_Contracts_1
public import Twilio_API_Types

extension Twilio.Path.Account {
    public struct IncomingPhoneNumber: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let resourceSid: String
    }
}

extension Twilio.Path.Account {
    public func incomingPhoneNumber(_ resourceSid: String) -> Twilio.Path.Account.IncomingPhoneNumber { .init(contract: contract, accountSid: accountSid, resourceSid: resourceSid) }
}

extension Twilio.Path.Account.IncomingPhoneNumber {
    public func get() async throws(Twilio.Failure) -> Twilio.IncomingPhoneNumber {
        try await self.contract.accounts.incomingPhoneNumbers.get(accountSid: self.accountSid, resourceSid: self.resourceSid)
    }

    public func update(
        accountSid: String? = nil,
        apiVersion: String? = nil,
        friendlyName: String? = nil,
        smsApplicationSid: String? = nil,
        smsFallbackMethod: TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Update.SmsFallbackMethod? = nil,
        smsFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        smsMethod: TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Update.SmsMethod? = nil,
        smsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        statusCallbackMethod: TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Update.StatusCallbackMethod? = nil,
        voiceApplicationSid: String? = nil,
        voiceCallerIdLookup: Bool? = nil,
        voiceFallbackMethod: TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Update.VoiceFallbackMethod? = nil,
        voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        voiceMethod: TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Update.VoiceMethod? = nil,
        voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        emergencyStatus: TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Update.EmergencyStatus? = nil,
        emergencyAddressSid: String? = nil,
        trunkSid: String? = nil,
        voiceReceiveMode: TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Update.VoiceReceiveMode? = nil,
        identitySid: String? = nil,
        addressSid: String? = nil,
        bundleSid: String? = nil
    ) async throws(Twilio.Failure) -> Twilio.IncomingPhoneNumber {
        try await self.contract.accounts.incomingPhoneNumbers.update(
            accountSid: self.accountSid,
            resourceSid: self.resourceSid,
            TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Update(
                accountSid: accountSid,
                apiVersion: apiVersion,
                friendlyName: friendlyName,
                smsApplicationSid: smsApplicationSid,
                smsFallbackMethod: smsFallbackMethod,
                smsFallbackUrl: smsFallbackUrl,
                smsMethod: smsMethod,
                smsUrl: smsUrl,
                statusCallback: statusCallback,
                statusCallbackMethod: statusCallbackMethod,
                voiceApplicationSid: voiceApplicationSid,
                voiceCallerIdLookup: voiceCallerIdLookup,
                voiceFallbackMethod: voiceFallbackMethod,
                voiceFallbackUrl: voiceFallbackUrl,
                voiceMethod: voiceMethod,
                voiceUrl: voiceUrl,
                emergencyStatus: emergencyStatus,
                emergencyAddressSid: emergencyAddressSid,
                trunkSid: trunkSid,
                voiceReceiveMode: voiceReceiveMode,
                identitySid: identitySid,
                addressSid: addressSid,
                bundleSid: bundleSid
            )
        )
    }

    public func delete() async throws(Twilio.Failure) { try await self.contract.accounts.incomingPhoneNumbers.delete(accountSid: self.accountSid, resourceSid: self.resourceSid) }
}
