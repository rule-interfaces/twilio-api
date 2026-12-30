public import Twilio_API_Verify_Types

extension Twilio.Verify.Path.V2 {
    public struct Services: Sendable {
        package let contract: TwilioVerifyContracts.API
    }
}

extension Twilio.Verify.Path.V2 {
    public var services: Twilio.Verify.Path.V2.Services { .init(contract: contract) }
}

extension Twilio.Verify.Path.V2.Services {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Verify.Failure) -> TwilioVerifyContracts.API.V2.Services.Reply.List {
        try await self.contract.v2.services.list(TwilioVerifyContracts.API.V2.Services.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(
        friendlyName: String,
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
        try await self.contract.v2.services.create(
            TwilioVerifyContracts.API.V2.Services.Request.Create(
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
}
