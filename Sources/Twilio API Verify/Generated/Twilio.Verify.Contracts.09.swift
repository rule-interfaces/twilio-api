import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_API_Verify_Types

extension TwilioVerifyContracts.API.V2.Services {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Verifications: Verifications.Interface, Sendable {
        public protocol Interface {
            func create(
                serviceSid: String,
                _ request: TwilioVerifyContracts.API.V2.Services.Verifications.Request.Create
            ) async throws(Twilio.Verify.Failure) -> HTTP.Reply.Message<TwilioVerifyContracts.API.V2.Services.Verifications.Reply.CreateHeaders, Twilio.Verify.ServiceVerification>
            func get(serviceSid: String, sid: String) async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceVerification
            func update(
                serviceSid: String,
                sid: String,
                _ request: TwilioVerifyContracts.API.V2.Services.Verifications.Request.Update
            ) async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceVerification
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Verifications: HTTP.Interface {}

extension TwilioVerifyContracts.API.V2.Services.Verifications.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Services"
        \.serviceSid
        "Verifications"
        HTTP.Body.form(TwilioVerifyContracts.API.V2.Services.Verifications.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, TwilioVerifyContracts.API.V2.Services.Verifications.Reply.CreateHeaders>, HTTP.Reply.JSON<Twilio.Verify.ServiceVerification.Codec>>,
            Twilio.Verify.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioVerifyContracts.API.V2.Services.Verifications.Reply.CreateHeaders.self), HTTP.Reply.JSON(Twilio.Verify.ServiceVerification.coder)),
            or: Twilio.Verify.Failure.refusal
        )
    }
}

extension TwilioVerifyContracts.API.V2.Services.Verifications.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Services"
        \.serviceSid
        "Verifications"
        \.sid
    }
}

extension TwilioVerifyContracts.API.V2.Services.Verifications.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Services"
        \.serviceSid
        "Verifications"
        \.sid
        HTTP.Body.form(TwilioVerifyContracts.API.V2.Services.Verifications.Request.Update.self)
    }
}

extension TwilioVerifyContracts.API.V2.Services.Verifications {
    public enum Request {}
}

extension TwilioVerifyContracts.API.V2.Services.Verifications.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form::Form.Coded {
        @Named("To")
        public var to: String
        @Named("Channel")
        public var channel: String
        @Named("CustomFriendlyName")
        public var customFriendlyName: String?
        @Named("CustomMessage")
        public var customMessage: String?
        @Named("SendDigits")
        public var sendDigits: String?
        @Named("Locale")
        public var locale: String?
        @Named("CustomCode")
        public var customCode: String?
        @Named("Amount")
        public var amount: String?
        @Named("Payee")
        public var payee: String?
        @Named("RateLimits")
        public var rateLimits: [String: String]?
        @Named("ChannelConfiguration")
        public var channelConfiguration: [String: String]?
        @Named("AppHash")
        public var appHash: String?
        @Named("TemplateSid")
        public var templateSid: String?
        @Named("TemplateCustomSubstitutions")
        public var templateCustomSubstitutions: String?
        @Named("Templates")
        public var templates: String?
        @Named("DeviceIp")
        public var deviceIp: String?
        @Named("EnableSnaClientToken")
        public var enableSnaClientToken: Bool?
        @Named("RiskCheck")
        public var riskCheck: TwilioVerifyContracts.API.V2.Services.Verifications.Request.Create.RiskCheck?
        @Named("Tags")
        public var tags: String?
        @Named("Risk.TelemetryId")
        public var riskTelemetryId: String?

        public init(
            to: String,
            channel: String,
            customFriendlyName: String? = nil,
            customMessage: String? = nil,
            sendDigits: String? = nil,
            locale: String? = nil,
            customCode: String? = nil,
            amount: String? = nil,
            payee: String? = nil,
            rateLimits: [String: String]? = nil,
            channelConfiguration: [String: String]? = nil,
            appHash: String? = nil,
            templateSid: String? = nil,
            templateCustomSubstitutions: String? = nil,
            templates: String? = nil,
            deviceIp: String? = nil,
            enableSnaClientToken: Bool? = nil,
            riskCheck: TwilioVerifyContracts.API.V2.Services.Verifications.Request.Create.RiskCheck? = nil,
            tags: String? = nil,
            riskTelemetryId: String? = nil
        ) {
            self.to = to
            self.channel = channel
            self.customFriendlyName = customFriendlyName
            self.customMessage = customMessage
            self.sendDigits = sendDigits
            self.locale = locale
            self.customCode = customCode
            self.amount = amount
            self.payee = payee
            self.rateLimits = rateLimits
            self.channelConfiguration = channelConfiguration
            self.appHash = appHash
            self.templateSid = templateSid
            self.templateCustomSubstitutions = templateCustomSubstitutions
            self.templates = templates
            self.deviceIp = deviceIp
            self.enableSnaClientToken = enableSnaClientToken
            self.riskCheck = riskCheck
            self.tags = tags
            self.riskTelemetryId = riskTelemetryId
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Verifications.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form::Form.Coded {
        @Named("Status")
        public var status: TwilioVerifyContracts.API.V2.Services.Verifications.Request.Update.Status

        public init(status: TwilioVerifyContracts.API.V2.Services.Verifications.Request.Update.Status) {
            self.status = status
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Verifications {
    public enum Reply {}
}

extension TwilioVerifyContracts.API.V2.Services.Verifications.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var retryAfter: String?
        public var twilioReachedRateLimit: String?

        public init(retryAfter: String? = nil, twilioReachedRateLimit: String? = nil) {
            self.retryAfter = retryAfter
            self.twilioReachedRateLimit = twilioReachedRateLimit
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Verifications.Request.Create.RiskCheck {
    public var description: String { rawValue }
}

extension TwilioVerifyContracts.API.V2.Services.Verifications.Request.Create {
    public enum RiskCheck: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case enable
        case disable
    }
}

extension TwilioVerifyContracts.API.V2.Services.Verifications.Reply.CreateHeaders {
    public static var names: [String] { ["Retry-After", "Twilio-Reached-Rate-Limit"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(retryAfter: values.retryAfter, twilioReachedRateLimit: values.twilioReachedRateLimit)
    }

    public var values: Values { .init(retryAfter: retryAfter, twilioReachedRateLimit: twilioReachedRateLimit) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioVerifyContracts.API.V2.Services.Verifications.Reply.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("Retry-After")
        public var retryAfter: String?
        @Named("Twilio-Reached-Rate-Limit")
        public var twilioReachedRateLimit: String?

        public init(retryAfter: String? = nil, twilioReachedRateLimit: String? = nil) {
            self.retryAfter = retryAfter
            self.twilioReachedRateLimit = twilioReachedRateLimit
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Verifications.Request.Update.Status {
    public var description: String { rawValue }
}

extension TwilioVerifyContracts.API.V2.Services.Verifications.Request.Update {
    public enum Status: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case canceled
        case approved
    }
}
