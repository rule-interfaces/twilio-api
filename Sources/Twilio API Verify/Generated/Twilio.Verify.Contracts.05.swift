public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_API_Verify_Types

extension TwilioVerifyContracts.API.V2.Services.Entities {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Factors: Factors.Interface, Sendable {
        public protocol Interface {
            func get(serviceSid: String, identity: String, sid: String) async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceEntityFactor
            func update(
                serviceSid: String,
                identity: String,
                sid: String,
                _ request: TwilioVerifyContracts.API.V2.Services.Entities.Factors.Request.Update
            ) async throws(Twilio.Verify.Failure) -> HTTP.Reply.Message<TwilioVerifyContracts.API.V2.Services.Entities.Factors.Reply.UpdateHeaders, Twilio.Verify.ServiceEntityFactor>
            func delete(serviceSid: String, identity: String, sid: String) async throws(Twilio.Verify.Failure)
            func list(
                serviceSid: String,
                identity: String,
                _ query: TwilioVerifyContracts.API.V2.Services.Entities.Factors.Request.ListQuery
            ) async throws(Twilio.Verify.Failure) -> TwilioVerifyContracts.API.V2.Services.Entities.Factors.Reply.List
            func create(
                serviceSid: String,
                identity: String,
                _ request: TwilioVerifyContracts.API.V2.Services.Entities.Factors.Request.Create
            ) async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceEntityNewFactor
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Entities.Factors: HTTP.Interface {}

extension TwilioVerifyContracts.API.V2.Services.Entities.Factors.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Services"
        \.serviceSid
        "Entities"
        \.identity
        "Factors"
        \.sid
    }
}

extension TwilioVerifyContracts.API.V2.Services.Entities.Factors.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Services"
        \.serviceSid
        "Entities"
        \.identity
        "Factors"
        \.sid
        HTTP.Body.form(TwilioVerifyContracts.API.V2.Services.Entities.Factors.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioVerifyContracts.API.V2.Services.Entities.Factors.Reply.UpdateHeaders>,
                HTTP.Reply.JSON<Twilio.Verify.ServiceEntityFactor.Codec>
            >,
            Twilio.Verify.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioVerifyContracts.API.V2.Services.Entities.Factors.Reply.UpdateHeaders.self), HTTP.Reply.JSON(Twilio.Verify.ServiceEntityFactor.coder)),
            or: Twilio.Verify.Failure.refusal
        )
    }
}

extension TwilioVerifyContracts.API.V2.Services.Entities.Factors.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/Services"
        \.serviceSid
        "Entities"
        \.identity
        "Factors"
        \.sid
    }
}

extension TwilioVerifyContracts.API.V2.Services.Entities.Factors.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Services"
        \.serviceSid
        "Entities"
        \.identity
        "Factors"
        HTTP.Query.form(TwilioVerifyContracts.API.V2.Services.Entities.Factors.Request.ListQuery.self)
    }
}

extension TwilioVerifyContracts.API.V2.Services.Entities.Factors.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Services"
        \.serviceSid
        "Entities"
        \.identity
        "Factors"
        HTTP.Body.form(TwilioVerifyContracts.API.V2.Services.Entities.Factors.Request.Create.self)
    }
}

extension TwilioVerifyContracts.API.V2.Services.Entities.Factors {
    public enum Request {}
}

extension TwilioVerifyContracts.API.V2.Services.Entities.Factors.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form::Form.Coded {
        @Named("AuthPayload")
        public var authPayload: String?
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("Config.NotificationToken")
        public var configNotificationToken: String?
        @Named("Config.SdkVersion")
        public var configSdkVersion: String?
        @Named("Config.TimeStep")
        public var configTimeStep: Int64?
        @Named("Config.Skew")
        public var configSkew: Int64?
        @Named("Config.CodeLength")
        public var configCodeLength: Int64?
        @Named("Config.Alg")
        public var configAlg: TwilioVerifyContracts.API.V2.Services.Entities.Factors.Request.Update.ConfigAlg?
        @Named("Config.NotificationPlatform")
        public var configNotificationPlatform: String?

        public init(
            authPayload: String? = nil,
            friendlyName: String? = nil,
            configNotificationToken: String? = nil,
            configSdkVersion: String? = nil,
            configTimeStep: Int64? = nil,
            configSkew: Int64? = nil,
            configCodeLength: Int64? = nil,
            configAlg: TwilioVerifyContracts.API.V2.Services.Entities.Factors.Request.Update.ConfigAlg? = nil,
            configNotificationPlatform: String? = nil
        ) {
            self.authPayload = authPayload
            self.friendlyName = friendlyName
            self.configNotificationToken = configNotificationToken
            self.configSdkVersion = configSdkVersion
            self.configTimeStep = configTimeStep
            self.configSkew = configSkew
            self.configCodeLength = configCodeLength
            self.configAlg = configAlg
            self.configNotificationPlatform = configNotificationPlatform
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Entities.Factors.Request {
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

extension TwilioVerifyContracts.API.V2.Services.Entities.Factors.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form::Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String
        @Named("FactorType")
        public var factorType: TwilioVerifyContracts.API.V2.Services.Entities.Factors.Request.Create.FactorType
        @Named("Binding.Alg")
        public var bindingAlg: String?
        @Named("Binding.PublicKey")
        public var bindingPublicKey: String?
        @Named("Config.AppId")
        public var configAppId: String?
        @Named("Config.NotificationPlatform")
        public var configNotificationPlatform: TwilioVerifyContracts.API.V2.Services.Entities.Factors.Request.Create.ConfigNotificationPlatform?
        @Named("Config.NotificationToken")
        public var configNotificationToken: String?
        @Named("Config.SdkVersion")
        public var configSdkVersion: String?
        @Named("Binding.Secret")
        public var bindingSecret: String?
        @Named("Config.TimeStep")
        public var configTimeStep: Int64?
        @Named("Config.Skew")
        public var configSkew: Int64?
        @Named("Config.CodeLength")
        public var configCodeLength: Int64?
        @Named("Config.Alg")
        public var configAlg: TwilioVerifyContracts.API.V2.Services.Entities.Factors.Request.Create.ConfigAlg?
        @Named("Metadata")
        public var metadata: [String: String]?

        public init(
            friendlyName: String,
            factorType: TwilioVerifyContracts.API.V2.Services.Entities.Factors.Request.Create.FactorType,
            bindingAlg: String? = nil,
            bindingPublicKey: String? = nil,
            configAppId: String? = nil,
            configNotificationPlatform: TwilioVerifyContracts.API.V2.Services.Entities.Factors.Request.Create.ConfigNotificationPlatform? = nil,
            configNotificationToken: String? = nil,
            configSdkVersion: String? = nil,
            bindingSecret: String? = nil,
            configTimeStep: Int64? = nil,
            configSkew: Int64? = nil,
            configCodeLength: Int64? = nil,
            configAlg: TwilioVerifyContracts.API.V2.Services.Entities.Factors.Request.Create.ConfigAlg? = nil,
            metadata: [String: String]? = nil
        ) {
            self.friendlyName = friendlyName
            self.factorType = factorType
            self.bindingAlg = bindingAlg
            self.bindingPublicKey = bindingPublicKey
            self.configAppId = configAppId
            self.configNotificationPlatform = configNotificationPlatform
            self.configNotificationToken = configNotificationToken
            self.configSdkVersion = configSdkVersion
            self.bindingSecret = bindingSecret
            self.configTimeStep = configTimeStep
            self.configSkew = configSkew
            self.configCodeLength = configCodeLength
            self.configAlg = configAlg
            self.metadata = metadata
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Entities.Factors {
    public enum Reply {}
}

extension TwilioVerifyContracts.API.V2.Services.Entities.Factors.Reply {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var twilioVerifyFactorSignature: String?

        public init(twilioVerifyFactorSignature: String? = nil) {
            self.twilioVerifyFactorSignature = twilioVerifyFactorSignature
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Entities.Factors.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var factors: [Twilio.Verify.ServiceEntityFactor]?
        public var meta: TwilioVerifyContracts.API.V2.Services.Entities.Factors.Reply.List.Meta?

        public init(factors: [Twilio.Verify.ServiceEntityFactor]? = nil, meta: TwilioVerifyContracts.API.V2.Services.Entities.Factors.Reply.List.Meta? = nil) {
            self.factors = factors
            self.meta = meta
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Entities.Factors.Request.Update.ConfigAlg {
    public var description: String { rawValue }
}

extension TwilioVerifyContracts.API.V2.Services.Entities.Factors.Request.Update {
    public enum ConfigAlg: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case sha1
        case sha256
        case sha512
    }
}

extension TwilioVerifyContracts.API.V2.Services.Entities.Factors.Reply.UpdateHeaders {
    public static var names: [String] { ["Twilio-Verify-Factor-Signature"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(twilioVerifyFactorSignature: values.twilioVerifyFactorSignature)
    }

    public var values: Values { .init(twilioVerifyFactorSignature: twilioVerifyFactorSignature) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioVerifyContracts.API.V2.Services.Entities.Factors.Reply.UpdateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("Twilio-Verify-Factor-Signature")
        public var twilioVerifyFactorSignature: String?

        public init(twilioVerifyFactorSignature: String? = nil) {
            self.twilioVerifyFactorSignature = twilioVerifyFactorSignature
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Entities.Factors.Reply.List {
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

extension TwilioVerifyContracts.API.V2.Services.Entities.Factors.Request.Create.FactorType {
    public var description: String { rawValue }
}

extension TwilioVerifyContracts.API.V2.Services.Entities.Factors.Request.Create.ConfigNotificationPlatform {
    public var description: String { rawValue }
}

extension TwilioVerifyContracts.API.V2.Services.Entities.Factors.Request.Create.ConfigAlg {
    public var description: String { rawValue }
}

extension TwilioVerifyContracts.API.V2.Services.Entities.Factors.Request.Create {
    public enum FactorType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case push
        case totp
        case passkeys
    }
}

extension TwilioVerifyContracts.API.V2.Services.Entities.Factors.Request.Create {
    public enum ConfigNotificationPlatform: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case apn
        case fcm
        case none
    }
}

extension TwilioVerifyContracts.API.V2.Services.Entities.Factors.Request.Create {
    public enum ConfigAlg: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case sha1
        case sha256
        case sha512
    }
}
