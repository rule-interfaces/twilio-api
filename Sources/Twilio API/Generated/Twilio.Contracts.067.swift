public import Coder
public import IETF_RFC_3986
public import Twilio
public import Twilio_API_Contracts_1
public import Twilio_API_Types

extension Twilio.Path.Account {
    public struct Application: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let sid: String
    }
}

extension Twilio.Path.Account {
    public func application(_ sid: String) -> Twilio.Path.Account.Application { .init(contract: contract, accountSid: accountSid, sid: sid) }
}

extension Twilio.Path.Account.Application {
    public func get() async throws(Twilio.Failure) -> Twilio.Application { try await self.contract.accounts.applications.get(accountSid: self.accountSid, sid: self.sid) }

    public func update(
        friendlyName: String? = nil,
        apiVersion: String? = nil,
        voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        voiceMethod: TwilioContracts1.Accounts.Applications.Request.Update.VoiceMethod? = nil,
        voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        voiceFallbackMethod: TwilioContracts1.Accounts.Applications.Request.Update.VoiceFallbackMethod? = nil,
        statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        statusCallbackMethod: TwilioContracts1.Accounts.Applications.Request.Update.StatusCallbackMethod? = nil,
        voiceCallerIdLookup: Bool? = nil,
        smsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        smsMethod: TwilioContracts1.Accounts.Applications.Request.Update.SmsMethod? = nil,
        smsFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        smsFallbackMethod: TwilioContracts1.Accounts.Applications.Request.Update.SmsFallbackMethod? = nil,
        smsStatusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        messageStatusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        publicApplicationConnectEnabled: Bool? = nil
    ) async throws(Twilio.Failure) -> Twilio.Application {
        try await self.contract.accounts.applications.update(
            accountSid: self.accountSid,
            sid: self.sid,
            TwilioContracts1.Accounts.Applications.Request.Update(
                friendlyName: friendlyName,
                apiVersion: apiVersion,
                voiceUrl: voiceUrl,
                voiceMethod: voiceMethod,
                voiceFallbackUrl: voiceFallbackUrl,
                voiceFallbackMethod: voiceFallbackMethod,
                statusCallback: statusCallback,
                statusCallbackMethod: statusCallbackMethod,
                voiceCallerIdLookup: voiceCallerIdLookup,
                smsUrl: smsUrl,
                smsMethod: smsMethod,
                smsFallbackUrl: smsFallbackUrl,
                smsFallbackMethod: smsFallbackMethod,
                smsStatusCallback: smsStatusCallback,
                messageStatusCallback: messageStatusCallback,
                publicApplicationConnectEnabled: publicApplicationConnectEnabled
            )
        )
    }

    public func delete() async throws(Twilio.Failure) { try await self.contract.accounts.applications.delete(accountSid: self.accountSid, sid: self.sid) }
}
