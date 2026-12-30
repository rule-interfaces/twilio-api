public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Verify_Types

extension Twilio.Verify.Path.V2 {
    public struct Service: Sendable {
        package let contract: TwilioVerifyContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Verify.Path.V2 {
    public func service(_ serviceSid: String) -> Twilio.Verify.Path.V2.Service { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.Verify.Path.V2.Service {
    public func verificationCheck(
        code: String? = nil,
        to: String? = nil,
        verificationSid: String? = nil,
        amount: String? = nil,
        payee: String? = nil,
        snaClientToken: String? = nil
    ) async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceVerificationCheck {
        try await self.contract.v2.services.verificationCheck(
            serviceSid: self.serviceSid,
            TwilioVerifyContracts.API.V2.Services.Request.VerificationCheck(code: code, to: to, verificationSid: verificationSid, amount: amount, payee: payee, snaClientToken: snaClientToken)
        ).body
    }

    public func get() async throws(Twilio.Verify.Failure) -> Twilio.Verify.Service { try await self.contract.v2.services.get(serviceSid: self.serviceSid) }

    public func update(
        friendlyName: String? = nil,
        codeLength: Int64? = nil,
        lookupEnabled: Bool? = nil,
        skipSmsToLandlines: Bool? = nil,
        dtmfInputRequired: Bool? = nil,
        ttsName: String? = nil,
        psd2Enabled: Bool? = nil,
        doNotShareWarningEnabled: Bool? = nil,
        customCodeEnabled: Bool? = nil,
        pushIncludeDate: Bool? = nil,
        pushApnCredentialSid: String? = nil,
        pushFcmCredentialSid: String? = nil,
        totpIssuer: String? = nil,
        totpTimeStep: Int64? = nil,
        totpCodeLength: Int64? = nil,
        totpSkew: Int64? = nil,
        defaultTemplateSid: String? = nil,
        whatsappMsgServiceSid: String? = nil,
        whatsappFrom: String? = nil,
        passkeysRelyingPartyId: String? = nil,
        passkeysRelyingPartyName: String? = nil,
        passkeysRelyingPartyOrigins: String? = nil,
        passkeysAuthenticatorAttachment: String? = nil,
        passkeysDiscoverableCredentials: String? = nil,
        passkeysUserVerification: String? = nil,
        emailFrom: String? = nil,
        emailFromName: String? = nil,
        emailTemplateId: String? = nil,
        verifyEventSubscriptionEnabled: Bool? = nil
    ) async throws(Twilio.Verify.Failure) -> Twilio.Verify.Service {
        try await self.contract.v2.services.update(
            serviceSid: self.serviceSid,
            TwilioVerifyContracts.API.V2.Services.Request.Update(
                friendlyName: friendlyName,
                codeLength: codeLength,
                lookupEnabled: lookupEnabled,
                skipSmsToLandlines: skipSmsToLandlines,
                dtmfInputRequired: dtmfInputRequired,
                ttsName: ttsName,
                psd2Enabled: psd2Enabled,
                doNotShareWarningEnabled: doNotShareWarningEnabled,
                customCodeEnabled: customCodeEnabled,
                pushIncludeDate: pushIncludeDate,
                pushApnCredentialSid: pushApnCredentialSid,
                pushFcmCredentialSid: pushFcmCredentialSid,
                totpIssuer: totpIssuer,
                totpTimeStep: totpTimeStep,
                totpCodeLength: totpCodeLength,
                totpSkew: totpSkew,
                defaultTemplateSid: defaultTemplateSid,
                whatsappMsgServiceSid: whatsappMsgServiceSid,
                whatsappFrom: whatsappFrom,
                passkeysRelyingPartyId: passkeysRelyingPartyId,
                passkeysRelyingPartyName: passkeysRelyingPartyName,
                passkeysRelyingPartyOrigins: passkeysRelyingPartyOrigins,
                passkeysAuthenticatorAttachment: passkeysAuthenticatorAttachment,
                passkeysDiscoverableCredentials: passkeysDiscoverableCredentials,
                passkeysUserVerification: passkeysUserVerification,
                emailFrom: emailFrom,
                emailFromName: emailFromName,
                emailTemplateId: emailTemplateId,
                verifyEventSubscriptionEnabled: verifyEventSubscriptionEnabled
            )
        )
    }

    public func delete() async throws(Twilio.Verify.Failure) { try await self.contract.v2.services.delete(serviceSid: self.serviceSid) }

    public func verificationCheckReply(
        code: String? = nil,
        to: String? = nil,
        verificationSid: String? = nil,
        amount: String? = nil,
        payee: String? = nil,
        snaClientToken: String? = nil
    ) async throws(Twilio.Verify.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Twilio.Verify.ServiceVerificationCheck> {
        try await self.contract.v2.services.verificationCheck(
            serviceSid: self.serviceSid,
            TwilioVerifyContracts.API.V2.Services.Request.VerificationCheck(code: code, to: to, verificationSid: verificationSid, amount: amount, payee: payee, snaClientToken: snaClientToken)
        )
    }
}
