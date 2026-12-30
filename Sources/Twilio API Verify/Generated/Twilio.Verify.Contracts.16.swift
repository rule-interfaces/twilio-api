public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_API_Verify_Types

extension TwilioVerifyContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Services: Services.Interface, Sendable {
        public protocol Interface {
            var accessTokens: TwilioVerifyContracts.API.V2.Services.AccessTokens { get }
            var rateLimits: TwilioVerifyContracts.API.V2.Services.RateLimits { get }
            var entities: TwilioVerifyContracts.API.V2.Services.Entities { get }
            var messagingConfigurations: TwilioVerifyContracts.API.V2.Services.MessagingConfigurations { get }
            var aitProtection: TwilioVerifyContracts.API.V2.Services.AitProtection { get }
            var verifications: TwilioVerifyContracts.API.V2.Services.Verifications { get }
            var webhooks: TwilioVerifyContracts.API.V2.Services.Webhooks { get }
            var passkeys: TwilioVerifyContracts.API.V2.Services.Passkeys { get }
            func list(_ query: TwilioVerifyContracts.API.V2.Services.Request.ListQuery) async throws(Twilio.Verify.Failure) -> TwilioVerifyContracts.API.V2.Services.Reply.List
            func create(_ request: TwilioVerifyContracts.API.V2.Services.Request.Create) async throws(Twilio.Verify.Failure) -> Twilio.Verify.Service
            func verificationCheck(
                serviceSid: String,
                _ request: TwilioVerifyContracts.API.V2.Services.Request.VerificationCheck
            ) async throws(Twilio.Verify.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Twilio.Verify.ServiceVerificationCheck>
            func get(serviceSid: String) async throws(Twilio.Verify.Failure) -> Twilio.Verify.Service
            func update(serviceSid: String, _ request: TwilioVerifyContracts.API.V2.Services.Request.Update) async throws(Twilio.Verify.Failure) -> Twilio.Verify.Service
            func delete(serviceSid: String) async throws(Twilio.Verify.Failure)
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services: HTTP.Interface {}

extension TwilioVerifyContracts.API.V2.Services.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Services"
        HTTP.Query.form(TwilioVerifyContracts.API.V2.Services.Request.ListQuery.self)
    }
}

extension TwilioVerifyContracts.API.V2.Services.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Services"
        HTTP.Body.form(TwilioVerifyContracts.API.V2.Services.Request.Create.self)
    }
}

extension TwilioVerifyContracts.API.V2.Services.VerificationCheck: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Services"
        \.serviceSid
        "VerificationCheck"
        HTTP.Body.form(TwilioVerifyContracts.API.V2.Services.Request.VerificationCheck.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Twilio.Verify.ServiceVerificationCheck.Codec>>, Twilio.Verify.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Twilio.Verify.ServiceVerificationCheck.coder)), or: Twilio.Verify.Failure.refusal)
    }
}

extension TwilioVerifyContracts.API.V2.Services.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Services"
        \.serviceSid
    }
}

extension TwilioVerifyContracts.API.V2.Services.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Services"
        \.serviceSid
        HTTP.Body.form(TwilioVerifyContracts.API.V2.Services.Request.Update.self)
    }
}

extension TwilioVerifyContracts.API.V2.Services.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/Services"
        \.serviceSid
    }
}

extension TwilioVerifyContracts.API.V2.Services {
    public enum Request {}
}

extension TwilioVerifyContracts.API.V2.Services.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form::Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String
        @Named("CodeLength")
        public var codeLength: Int64?
        @Named("LookupEnabled")
        public var lookupEnabled: Bool?
        @Named("SkipSmsToLandlines")
        public var skipSmsToLandlines: Bool?
        @Named("DtmfInputRequired")
        public var dtmfInputRequired: Bool?
        @Named("TtsName")
        public var ttsName: String?
        @Named("Psd2Enabled")
        public var psd2Enabled: Bool?
        @Named("DoNotShareWarningEnabled")
        public var doNotShareWarningEnabled: Bool?
        @Named("CustomCodeEnabled")
        public var customCodeEnabled: Bool?
        @Named("Push.IncludeDate")
        public var pushIncludeDate: Bool?
        @Named("Push.ApnCredentialSid")
        public var pushApnCredentialSid: String?
        @Named("Push.FcmCredentialSid")
        public var pushFcmCredentialSid: String?
        @Named("Totp.Issuer")
        public var totpIssuer: String?
        @Named("Totp.TimeStep")
        public var totpTimeStep: Int64?
        @Named("Totp.CodeLength")
        public var totpCodeLength: Int64?
        @Named("Totp.Skew")
        public var totpSkew: Int64?
        @Named("DefaultTemplateSid")
        public var defaultTemplateSid: String?
        @Named("Whatsapp.MsgServiceSid")
        public var whatsappMsgServiceSid: String?
        @Named("Whatsapp.From")
        public var whatsappFrom: String?
        @Named("Passkeys.RelyingParty.Id")
        public var passkeysRelyingPartyId: String?
        @Named("Passkeys.RelyingParty.Name")
        public var passkeysRelyingPartyName: String?
        @Named("Passkeys.RelyingParty.Origins")
        public var passkeysRelyingPartyOrigins: String?
        @Named("Passkeys.AuthenticatorAttachment")
        public var passkeysAuthenticatorAttachment: String?
        @Named("Passkeys.DiscoverableCredentials")
        public var passkeysDiscoverableCredentials: String?
        @Named("Passkeys.UserVerification")
        public var passkeysUserVerification: String?
        @Named("Email.From")
        public var emailFrom: String?
        @Named("Email.FromName")
        public var emailFromName: String?
        @Named("Email.TemplateId")
        public var emailTemplateId: String?
        @Named("VerifyEventSubscriptionEnabled")
        public var verifyEventSubscriptionEnabled: Bool?

        public init(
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
        ) {
            self.friendlyName = friendlyName
            self.codeLength = codeLength
            self.lookupEnabled = lookupEnabled
            self.skipSmsToLandlines = skipSmsToLandlines
            self.dtmfInputRequired = dtmfInputRequired
            self.ttsName = ttsName
            self.psd2Enabled = psd2Enabled
            self.doNotShareWarningEnabled = doNotShareWarningEnabled
            self.customCodeEnabled = customCodeEnabled
            self.pushIncludeDate = pushIncludeDate
            self.pushApnCredentialSid = pushApnCredentialSid
            self.pushFcmCredentialSid = pushFcmCredentialSid
            self.totpIssuer = totpIssuer
            self.totpTimeStep = totpTimeStep
            self.totpCodeLength = totpCodeLength
            self.totpSkew = totpSkew
            self.defaultTemplateSid = defaultTemplateSid
            self.whatsappMsgServiceSid = whatsappMsgServiceSid
            self.whatsappFrom = whatsappFrom
            self.passkeysRelyingPartyId = passkeysRelyingPartyId
            self.passkeysRelyingPartyName = passkeysRelyingPartyName
            self.passkeysRelyingPartyOrigins = passkeysRelyingPartyOrigins
            self.passkeysAuthenticatorAttachment = passkeysAuthenticatorAttachment
            self.passkeysDiscoverableCredentials = passkeysDiscoverableCredentials
            self.passkeysUserVerification = passkeysUserVerification
            self.emailFrom = emailFrom
            self.emailFromName = emailFromName
            self.emailTemplateId = emailTemplateId
            self.verifyEventSubscriptionEnabled = verifyEventSubscriptionEnabled
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct VerificationCheck: Hashable, Sendable, Form::Form.Coded {
        @Named("Code")
        public var code: String?
        @Named("To")
        public var to: String?
        @Named("VerificationSid")
        public var verificationSid: String?
        @Named("Amount")
        public var amount: String?
        @Named("Payee")
        public var payee: String?
        @Named("SnaClientToken")
        public var snaClientToken: String?

        public init(code: String? = nil, to: String? = nil, verificationSid: String? = nil, amount: String? = nil, payee: String? = nil, snaClientToken: String? = nil) {
            self.code = code
            self.to = to
            self.verificationSid = verificationSid
            self.amount = amount
            self.payee = payee
            self.snaClientToken = snaClientToken
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form::Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("CodeLength")
        public var codeLength: Int64?
        @Named("LookupEnabled")
        public var lookupEnabled: Bool?
        @Named("SkipSmsToLandlines")
        public var skipSmsToLandlines: Bool?
        @Named("DtmfInputRequired")
        public var dtmfInputRequired: Bool?
        @Named("TtsName")
        public var ttsName: String?
        @Named("Psd2Enabled")
        public var psd2Enabled: Bool?
        @Named("DoNotShareWarningEnabled")
        public var doNotShareWarningEnabled: Bool?
        @Named("CustomCodeEnabled")
        public var customCodeEnabled: Bool?
        @Named("Push.IncludeDate")
        public var pushIncludeDate: Bool?
        @Named("Push.ApnCredentialSid")
        public var pushApnCredentialSid: String?
        @Named("Push.FcmCredentialSid")
        public var pushFcmCredentialSid: String?
        @Named("Totp.Issuer")
        public var totpIssuer: String?
        @Named("Totp.TimeStep")
        public var totpTimeStep: Int64?
        @Named("Totp.CodeLength")
        public var totpCodeLength: Int64?
        @Named("Totp.Skew")
        public var totpSkew: Int64?
        @Named("DefaultTemplateSid")
        public var defaultTemplateSid: String?
        @Named("Whatsapp.MsgServiceSid")
        public var whatsappMsgServiceSid: String?
        @Named("Whatsapp.From")
        public var whatsappFrom: String?
        @Named("Passkeys.RelyingParty.Id")
        public var passkeysRelyingPartyId: String?
        @Named("Passkeys.RelyingParty.Name")
        public var passkeysRelyingPartyName: String?
        @Named("Passkeys.RelyingParty.Origins")
        public var passkeysRelyingPartyOrigins: String?
        @Named("Passkeys.AuthenticatorAttachment")
        public var passkeysAuthenticatorAttachment: String?
        @Named("Passkeys.DiscoverableCredentials")
        public var passkeysDiscoverableCredentials: String?
        @Named("Passkeys.UserVerification")
        public var passkeysUserVerification: String?
        @Named("Email.From")
        public var emailFrom: String?
        @Named("Email.FromName")
        public var emailFromName: String?
        @Named("Email.TemplateId")
        public var emailTemplateId: String?
        @Named("VerifyEventSubscriptionEnabled")
        public var verifyEventSubscriptionEnabled: Bool?

        public init(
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
        ) {
            self.friendlyName = friendlyName
            self.codeLength = codeLength
            self.lookupEnabled = lookupEnabled
            self.skipSmsToLandlines = skipSmsToLandlines
            self.dtmfInputRequired = dtmfInputRequired
            self.ttsName = ttsName
            self.psd2Enabled = psd2Enabled
            self.doNotShareWarningEnabled = doNotShareWarningEnabled
            self.customCodeEnabled = customCodeEnabled
            self.pushIncludeDate = pushIncludeDate
            self.pushApnCredentialSid = pushApnCredentialSid
            self.pushFcmCredentialSid = pushFcmCredentialSid
            self.totpIssuer = totpIssuer
            self.totpTimeStep = totpTimeStep
            self.totpCodeLength = totpCodeLength
            self.totpSkew = totpSkew
            self.defaultTemplateSid = defaultTemplateSid
            self.whatsappMsgServiceSid = whatsappMsgServiceSid
            self.whatsappFrom = whatsappFrom
            self.passkeysRelyingPartyId = passkeysRelyingPartyId
            self.passkeysRelyingPartyName = passkeysRelyingPartyName
            self.passkeysRelyingPartyOrigins = passkeysRelyingPartyOrigins
            self.passkeysAuthenticatorAttachment = passkeysAuthenticatorAttachment
            self.passkeysDiscoverableCredentials = passkeysDiscoverableCredentials
            self.passkeysUserVerification = passkeysUserVerification
            self.emailFrom = emailFrom
            self.emailFromName = emailFromName
            self.emailTemplateId = emailTemplateId
            self.verifyEventSubscriptionEnabled = verifyEventSubscriptionEnabled
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services {
    public enum Reply {}
}

extension TwilioVerifyContracts.API.V2.Services.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var services: [Twilio.Verify.Service]?
        public var meta: TwilioVerifyContracts.API.V2.Services.Reply.List.Meta?

        public init(services: [Twilio.Verify.Service]? = nil, meta: TwilioVerifyContracts.API.V2.Services.Reply.List.Meta? = nil) {
            self.services = services
            self.meta = meta
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var firstPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var key: String?
        public var nextPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var page: Int64?
        public var pageSize: Int64?
        public var previousPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            firstPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            key: String? = nil,
            nextPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            previousPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.firstPageUrl = firstPageUrl
            self.key = key
            self.nextPageUrl = nextPageUrl
            self.page = page
            self.pageSize = pageSize
            self.previousPageUrl = previousPageUrl
            self.url = url
        }
    }
}
