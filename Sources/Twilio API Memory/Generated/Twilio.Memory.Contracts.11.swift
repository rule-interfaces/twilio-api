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
public import JSON
public import JSON_Macros
public import Twilio_API_Memory_Types

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IdentityResolutionSettings: IdentityResolutionSettings.Interface, Sendable {
        public protocol Interface {
            func get(
                storeId: String
            ) async throws(Twilio.Memory.Failure)
                -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.ControlPlane.Stores.IdentityResolutionSettings.Reply.GetHeaders, Twilio.Memory.IdentityResolutionSettings>
            func update(
                storeId: String,
                _ headers: TwilioMemoryContracts.API.V1.ControlPlane.Stores.IdentityResolutionSettings.Request.UpdateHeaders,
                _ request: TwilioMemoryContracts.API.V1.ControlPlane.Stores.IdentityResolutionSettings.Request.Update
            ) async throws(Twilio.Memory.Failure)
                -> HTTP.Reply.Message<
                    TwilioMemoryContracts.API.V1.ControlPlane.Stores.IdentityResolutionSettings.Reply.UpdateHeaders,
                    TwilioMemoryContracts.API.V1.ControlPlane.Stores.IdentityResolutionSettings.Reply.Update
                >
        }
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.IdentityResolutionSettings: HTTP.Interface {}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.IdentityResolutionSettings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/ControlPlane/Stores"
        \.storeId
        "IdentityResolutionSettings"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioMemoryContracts.API.V1.ControlPlane.Stores.IdentityResolutionSettings.Reply.GetHeaders>,
                HTTP.Reply.JSON<Twilio.Memory.IdentityResolutionSettings.Codec>
            >,
            Twilio.Memory.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioMemoryContracts.API.V1.ControlPlane.Stores.IdentityResolutionSettings.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Twilio.Memory.IdentityResolutionSettings.coder)
            ),
            or: Twilio.Memory.Failure.refusal
        )
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.IdentityResolutionSettings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/ControlPlane/Stores"
        \.storeId
        "IdentityResolutionSettings"
        HTTP.Header.record(TwilioMemoryContracts.API.V1.ControlPlane.Stores.IdentityResolutionSettings.Request.UpdateHeaders.self)
        HTTP.Body.json(TwilioMemoryContracts.API.V1.ControlPlane.Stores.IdentityResolutionSettings.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioMemoryContracts.API.V1.ControlPlane.Stores.IdentityResolutionSettings.Reply.UpdateHeaders>,
                HTTP.Reply.JSON<TwilioMemoryContracts.API.V1.ControlPlane.Stores.IdentityResolutionSettings.Reply.Update.Codec>
            >,
            Twilio.Memory.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioMemoryContracts.API.V1.ControlPlane.Stores.IdentityResolutionSettings.Reply.UpdateHeaders.self),
                HTTP.Reply.JSON(TwilioMemoryContracts.API.V1.ControlPlane.Stores.IdentityResolutionSettings.Reply.Update.coder)
            ),
            or: Twilio.Memory.Failure.refusal
        )
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.IdentityResolutionSettings {
    public enum Request {}
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.IdentityResolutionSettings.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.IdentityResolutionSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("identifierConfigs")
        public var identifierConfigs: [Twilio.Memory.IdentifierConfig]
        @Named("matchingRules")
        public var matchingRules: [String]

        public init(identifierConfigs: [Twilio.Memory.IdentifierConfig], matchingRules: [String]) {
            self.identifierConfigs = identifierConfigs
            self.matchingRules = matchingRules
        }
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.IdentityResolutionSettings {
    public enum Reply {}
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.IdentityResolutionSettings.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.IdentityResolutionSettings.Reply {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var operationId: String?
        public var location: String?
        public var retryAfter: Int64?

        public init(operationId: String? = nil, location: String? = nil, retryAfter: Int64? = nil) {
            self.operationId = operationId
            self.location = location
            self.retryAfter = retryAfter
        }
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.IdentityResolutionSettings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var message: String?
        @Named("statusUrl")
        public var statusUrl: String?

        public init(message: String? = nil, statusUrl: String? = nil) {
            self.message = message
            self.statusUrl = statusUrl
        }
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.IdentityResolutionSettings.Reply.GetHeaders {
    public static var names: [String] { ["ETag"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag)
    }

    public var values: Values { .init(eTag: eTag) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.IdentityResolutionSettings.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.IdentityResolutionSettings.Request.UpdateHeaders {
    public static var names: [String] { ["If-Match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifMatch: values.ifMatch)
    }

    public var values: Values { .init(ifMatch: ifMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.IdentityResolutionSettings.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Match")
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.IdentityResolutionSettings.Reply.UpdateHeaders {
    public static var names: [String] { ["Operation-Id", "Location", "Retry-After"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(operationId: values.operationId, location: values.location, retryAfter: values.retryAfter)
    }

    public var values: Values { .init(operationId: operationId, location: location, retryAfter: retryAfter) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.IdentityResolutionSettings.Reply.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Operation-Id")
        public var operationId: String?
        @Named("Location")
        public var location: String?
        @Named("Retry-After")
        public var retryAfter: Int64?

        public init(operationId: String? = nil, location: String? = nil, retryAfter: Int64? = nil) {
            self.operationId = operationId
            self.location = location
            self.retryAfter = retryAfter
        }
    }
}
