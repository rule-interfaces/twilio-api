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

extension TwilioMemoryContracts.API.V1.Stores.Profiles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            func update(
                storeId: String,
                _ request: TwilioMemoryContracts.API.V1.Stores.Profiles.Bulk.Request.Update
            ) async throws(Twilio.Memory.Failure) -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.Stores.Profiles.Bulk.Reply.UpdateHeaders, Twilio.Memory.BulkOperationCreatedResponse>
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Bulk: HTTP.Interface {}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Bulk.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/Stores"
        \.storeId
        "Profiles/Bulk"
        HTTP.Body.json(TwilioMemoryContracts.API.V1.Stores.Profiles.Bulk.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioMemoryContracts.API.V1.Stores.Profiles.Bulk.Reply.UpdateHeaders>,
                HTTP.Reply.JSON<Twilio.Memory.BulkOperationCreatedResponse.Codec>
            >,
            Twilio.Memory.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioMemoryContracts.API.V1.Stores.Profiles.Bulk.Reply.UpdateHeaders.self), HTTP.Reply.JSON(Twilio.Memory.BulkOperationCreatedResponse.coder)),
            or: Twilio.Memory.Failure.refusal
        )
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Bulk {
    public enum Request {}
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Bulk.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var profiles: [Twilio.Memory.ProfileData]?

        public init(profiles: [Twilio.Memory.ProfileData]? = nil) {
            self.profiles = profiles
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Bulk {
    public enum Reply {}
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Bulk.Reply {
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

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Bulk.Reply.UpdateHeaders {
    public static var names: [String] { ["Operation-Id", "Location", "Retry-After"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(operationId: values.operationId, location: values.location, retryAfter: values.retryAfter)
    }

    public var values: Values { .init(operationId: operationId, location: location, retryAfter: retryAfter) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Bulk.Reply.UpdateHeaders {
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
