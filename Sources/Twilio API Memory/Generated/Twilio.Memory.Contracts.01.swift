import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_API_Memory_Types

extension TwilioMemoryContracts.API.V1.Stores.Profiles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lookup: Lookup.Interface, Sendable {
        public protocol Interface {
            func create(
                storeId: String,
                _ request: TwilioMemoryContracts.API.V1.Stores.Profiles.Lookup.Request.Create
            ) async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.Stores.Profiles.Lookup.Reply.Create
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Lookup: HTTP.Interface {}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Lookup.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Stores"
        \.storeId
        "Profiles/Lookup"
        HTTP.Body.json(TwilioMemoryContracts.API.V1.Stores.Profiles.Lookup.Request.Create.self)
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Lookup {
    public enum Request {}
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Lookup.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("idType")
        public var idType: String
        public var value: String

        public init(idType: String, value: String) {
            self.idType = idType
            self.value = value
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Lookup {
    public enum Reply {}
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Lookup.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("normalizedValue")
        public var normalizedValue: String?
        public var profiles: [String]?

        public init(normalizedValue: String? = nil, profiles: [String]? = nil) {
            self.normalizedValue = normalizedValue
            self.profiles = profiles
        }
    }
}
