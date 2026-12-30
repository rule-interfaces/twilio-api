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
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_API_Messaging_Types

extension TwilioMessagingContracts.API.V1.Services.Compliance {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usa2p: Usa2p.Interface, Sendable {
        public protocol Interface {
            var usecases: TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Usecases { get }
            func list(
                serviceSid: String,
                _ query: TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Request.ListQuery,
                _ headers: TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Request.ListHeaders
            ) async throws(Twilio.Messaging.Failure) -> TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Reply.List
            func create(
                serviceSid: String,
                _ headers: TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Request.CreateHeaders,
                _ request: TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Request.Create
            ) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1ServiceUsAppToPersonResponse
            func get(
                serviceSid: String,
                sid: String,
                _ headers: TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Request.GetHeaders
            ) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1ServiceUsAppToPersonResponse
            func update(
                serviceSid: String,
                sid: String,
                _ headers: TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Request.UpdateHeaders,
                _ request: TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Request.Update
            ) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1ServiceUsAppToPersonResponse
            func delete(serviceSid: String, sid: String) async throws(Twilio.Messaging.Failure)
        }
    }
}

extension TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p: HTTP.Interface {}

extension TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "Compliance/Usa2p"
        HTTP.Query.form(TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Request.ListQuery.self)
        HTTP.Header.record(TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Request.ListHeaders.self)
    }
}

extension TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.serviceSid
        "Compliance/Usa2p"
        HTTP.Header.record(TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Request.CreateHeaders.self)
        HTTP.Body.form(TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Request.Create.self)
    }
}

extension TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/Services/{}/Compliance/Usa2p/Usecases")
        "v1/Services"
        \.serviceSid
        "Compliance/Usa2p"
        \.sid
        HTTP.Header.record(TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Request.GetHeaders.self)
    }
}

extension TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.serviceSid
        "Compliance/Usa2p"
        \.sid
        HTTP.Header.record(TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Request.UpdateHeaders.self)
        HTTP.Body.form(TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Request.Update.self)
    }
}

extension TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Services"
        \.serviceSid
        "Compliance/Usa2p"
        \.sid
    }
}

extension TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p {
    public enum Request {}
}

extension TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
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

extension TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xTwilioApiVersion: String?

        public init(xTwilioApiVersion: String? = nil) {
            self.xTwilioApiVersion = xTwilioApiVersion
        }
    }
}

extension TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xTwilioApiVersion: String?

        public init(xTwilioApiVersion: String? = nil) {
            self.xTwilioApiVersion = xTwilioApiVersion
        }
    }
}

extension TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("BrandRegistrationSid")
        public var brandRegistrationSid: String
        @Named("Description")
        public var description: String
        @Named("MessageFlow")
        public var messageFlow: String
        @Named("MessageSamples")
        public var messageSamples: [String]
        @Named("UsAppToPersonUsecase")
        public var usAppToPersonUsecase: String
        @Named("HasEmbeddedLinks")
        public var hasEmbeddedLinks: Bool
        @Named("HasEmbeddedPhone")
        public var hasEmbeddedPhone: Bool
        @Named("OptInMessage")
        public var optInMessage: String?
        @Named("OptOutMessage")
        public var optOutMessage: String?
        @Named("HelpMessage")
        public var helpMessage: String?
        @Named("OptInKeywords")
        public var optInKeywords: [String]?
        @Named("OptOutKeywords")
        public var optOutKeywords: [String]?
        @Named("HelpKeywords")
        public var helpKeywords: [String]?
        @Named("SubscriberOptIn")
        public var subscriberOptIn: Bool?
        @Named("AgeGated")
        public var ageGated: Bool?
        @Named("DirectLending")
        public var directLending: Bool?
        @Named("PrivacyPolicyUrl")
        public var privacyPolicyUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("TermsAndConditionsUrl")
        public var termsAndConditionsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            brandRegistrationSid: String,
            description: String,
            messageFlow: String,
            messageSamples: [String],
            usAppToPersonUsecase: String,
            hasEmbeddedLinks: Bool,
            hasEmbeddedPhone: Bool,
            optInMessage: String? = nil,
            optOutMessage: String? = nil,
            helpMessage: String? = nil,
            optInKeywords: [String]? = nil,
            optOutKeywords: [String]? = nil,
            helpKeywords: [String]? = nil,
            subscriberOptIn: Bool? = nil,
            ageGated: Bool? = nil,
            directLending: Bool? = nil,
            privacyPolicyUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            termsAndConditionsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.brandRegistrationSid = brandRegistrationSid
            self.description = description
            self.messageFlow = messageFlow
            self.messageSamples = messageSamples
            self.usAppToPersonUsecase = usAppToPersonUsecase
            self.hasEmbeddedLinks = hasEmbeddedLinks
            self.hasEmbeddedPhone = hasEmbeddedPhone
            self.optInMessage = optInMessage
            self.optOutMessage = optOutMessage
            self.helpMessage = helpMessage
            self.optInKeywords = optInKeywords
            self.optOutKeywords = optOutKeywords
            self.helpKeywords = helpKeywords
            self.subscriberOptIn = subscriberOptIn
            self.ageGated = ageGated
            self.directLending = directLending
            self.privacyPolicyUrl = privacyPolicyUrl
            self.termsAndConditionsUrl = termsAndConditionsUrl
        }
    }
}

extension TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xTwilioApiVersion: String?

        public init(xTwilioApiVersion: String? = nil) {
            self.xTwilioApiVersion = xTwilioApiVersion
        }
    }
}

extension TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xTwilioApiVersion: String?

        public init(xTwilioApiVersion: String? = nil) {
            self.xTwilioApiVersion = xTwilioApiVersion
        }
    }
}

extension TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("HasEmbeddedLinks")
        public var hasEmbeddedLinks: Bool
        @Named("HasEmbeddedPhone")
        public var hasEmbeddedPhone: Bool
        @Named("MessageSamples")
        public var messageSamples: [String]
        @Named("MessageFlow")
        public var messageFlow: String
        @Named("Description")
        public var description: String
        @Named("AgeGated")
        public var ageGated: Bool
        @Named("DirectLending")
        public var directLending: Bool
        @Named("PrivacyPolicyUrl")
        public var privacyPolicyUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("TermsAndConditionsUrl")
        public var termsAndConditionsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            hasEmbeddedLinks: Bool,
            hasEmbeddedPhone: Bool,
            messageSamples: [String],
            messageFlow: String,
            description: String,
            ageGated: Bool,
            directLending: Bool,
            privacyPolicyUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            termsAndConditionsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.hasEmbeddedLinks = hasEmbeddedLinks
            self.hasEmbeddedPhone = hasEmbeddedPhone
            self.messageSamples = messageSamples
            self.messageFlow = messageFlow
            self.description = description
            self.ageGated = ageGated
            self.directLending = directLending
            self.privacyPolicyUrl = privacyPolicyUrl
            self.termsAndConditionsUrl = termsAndConditionsUrl
        }
    }
}

extension TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p {
    public enum Reply {}
}

extension TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var compliance: [Twilio.Messaging.V1ServiceUsAppToPersonResponse]?
        public var meta: TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Reply.List.Meta?

        public init(compliance: [Twilio.Messaging.V1ServiceUsAppToPersonResponse]? = nil, meta: TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Reply.List.Meta? = nil) {
            self.compliance = compliance
            self.meta = meta
        }
    }
}

extension TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Request.ListHeaders {
    public static var names: [String] { ["X-Twilio-Api-Version"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xTwilioApiVersion: values.xTwilioApiVersion)
    }

    public var values: Values { .init(xTwilioApiVersion: xTwilioApiVersion) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Twilio-Api-Version")
        public var xTwilioApiVersion: String?

        public init(xTwilioApiVersion: String? = nil) {
            self.xTwilioApiVersion = xTwilioApiVersion
        }
    }
}

extension TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Reply.List {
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

extension TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Request.CreateHeaders {
    public static var names: [String] { ["X-Twilio-Api-Version"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xTwilioApiVersion: values.xTwilioApiVersion)
    }

    public var values: Values { .init(xTwilioApiVersion: xTwilioApiVersion) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Twilio-Api-Version")
        public var xTwilioApiVersion: String?

        public init(xTwilioApiVersion: String? = nil) {
            self.xTwilioApiVersion = xTwilioApiVersion
        }
    }
}

extension TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Request.GetHeaders {
    public static var names: [String] { ["X-Twilio-Api-Version"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xTwilioApiVersion: values.xTwilioApiVersion)
    }

    public var values: Values { .init(xTwilioApiVersion: xTwilioApiVersion) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Twilio-Api-Version")
        public var xTwilioApiVersion: String?

        public init(xTwilioApiVersion: String? = nil) {
            self.xTwilioApiVersion = xTwilioApiVersion
        }
    }
}

extension TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Request.UpdateHeaders {
    public static var names: [String] { ["X-Twilio-Api-Version"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xTwilioApiVersion: values.xTwilioApiVersion)
    }

    public var values: Values { .init(xTwilioApiVersion: xTwilioApiVersion) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Twilio-Api-Version")
        public var xTwilioApiVersion: String?

        public init(xTwilioApiVersion: String? = nil) {
            self.xTwilioApiVersion = xTwilioApiVersion
        }
    }
}
