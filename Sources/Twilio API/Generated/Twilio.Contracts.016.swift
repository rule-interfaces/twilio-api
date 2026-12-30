public import Coder
public import IETF_RFC_3986
public import Twilio
public import Twilio_API_Contracts_1
public import Twilio_API_Types

extension Twilio.Path.Account.IncomingPhoneNumbers {
    public struct Mobile: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
    }
}

extension Twilio.Path.Account.IncomingPhoneNumbers {
    public var mobile: Twilio.Path.Account.IncomingPhoneNumbers.Mobile { .init(contract: contract, accountSid: accountSid) }
}

extension Twilio.Path.Account.IncomingPhoneNumbers.Mobile {
    public func list(
        beta: Bool? = nil,
        friendlyName: String? = nil,
        phoneNumber: String? = nil,
        origin: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Failure) -> TwilioContracts1.Accounts.IncomingPhoneNumbers.Mobile.Reply.List {
        try await self.contract.accounts.incomingPhoneNumbers.mobile.list(
            accountSid: self.accountSid,
            TwilioContracts1.Accounts.IncomingPhoneNumbers.Mobile.Request.ListQuery(
                beta: beta,
                friendlyName: friendlyName,
                phoneNumber: phoneNumber,
                origin: origin,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        )
    }

    public func create(
        phoneNumber: String,
        apiVersion: String? = nil,
        friendlyName: String? = nil,
        smsApplicationSid: String? = nil,
        smsFallbackMethod: TwilioContracts1.Accounts.IncomingPhoneNumbers.Mobile.Request.Create.SmsFallbackMethod? = nil,
        smsFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        smsMethod: TwilioContracts1.Accounts.IncomingPhoneNumbers.Mobile.Request.Create.SmsMethod? = nil,
        smsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        statusCallbackMethod: TwilioContracts1.Accounts.IncomingPhoneNumbers.Mobile.Request.Create.StatusCallbackMethod? = nil,
        voiceApplicationSid: String? = nil,
        voiceCallerIdLookup: Bool? = nil,
        voiceFallbackMethod: TwilioContracts1.Accounts.IncomingPhoneNumbers.Mobile.Request.Create.VoiceFallbackMethod? = nil,
        voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        voiceMethod: TwilioContracts1.Accounts.IncomingPhoneNumbers.Mobile.Request.Create.VoiceMethod? = nil,
        voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        identitySid: String? = nil,
        addressSid: String? = nil,
        emergencyStatus: TwilioContracts1.Accounts.IncomingPhoneNumbers.Mobile.Request.Create.EmergencyStatus? = nil,
        emergencyAddressSid: String? = nil,
        trunkSid: String? = nil,
        voiceReceiveMode: TwilioContracts1.Accounts.IncomingPhoneNumbers.Mobile.Request.Create.VoiceReceiveMode? = nil,
        bundleSid: String? = nil
    ) async throws(Twilio.Failure) -> Twilio.IncomingPhoneNumberMobile {
        try await self.contract.accounts.incomingPhoneNumbers.mobile.create(
            accountSid: self.accountSid,
            TwilioContracts1.Accounts.IncomingPhoneNumbers.Mobile.Request.Create(
                phoneNumber: phoneNumber,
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
                identitySid: identitySid,
                addressSid: addressSid,
                emergencyStatus: emergencyStatus,
                emergencyAddressSid: emergencyAddressSid,
                trunkSid: trunkSid,
                voiceReceiveMode: voiceReceiveMode,
                bundleSid: bundleSid
            )
        )
    }
}
