import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_API_Memory_Types

extension TwilioMemoryContracts.API.V1.Stores.Profiles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Identifiers: Identifiers.Interface, Sendable {
        public protocol Interface {
            func list(storeId: String, profileId: String) async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers.Reply.List
            func create(
                storeId: String,
                profileId: String,
                _ request: TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers.Request.Create
            ) async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers.Reply.Create
            func get(storeId: String, profileId: String, idType: String) async throws(Twilio.Memory.Failure) -> Twilio.Memory.IdentifierSet
            func update(
                storeId: String,
                profileId: String,
                idType: String,
                _ request: TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers.Request.Update
            ) async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers.Reply.Update
            func delete(
                storeId: String,
                profileId: String,
                idType: String,
                _ query: TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers.Request.DeleteQuery
            ) async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers.Reply.Delete
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers: HTTP.Interface {}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/Stores/{}/Profiles/Imports/{}")
        "v1/Stores"
        \.storeId
        "Profiles"
        \.profileId
        "Identifiers"
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Stores"
        \.storeId
        "Profiles"
        \.profileId
        "Identifiers"
        HTTP.Body.json(TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers.Request.Create.self)
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Stores"
        \.storeId
        "Profiles"
        \.profileId
        "Identifiers"
        \.idType
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/Stores"
        \.storeId
        "Profiles"
        \.profileId
        "Identifiers"
        \.idType
        HTTP.Body.json(TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers.Request.Update.self)
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Stores"
        \.storeId
        "Profiles"
        \.profileId
        "Identifiers"
        \.idType
        HTTP.Query.form(TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers.Request.DeleteQuery.self)
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers {
    public enum Request {}
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers.Request {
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

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("idType")
        public var idType: String
        @Named("oldValue")
        public var oldValue: String
        @Named("newValue")
        public var newValue: String

        public init(idType: String, oldValue: String, newValue: String) {
            self.idType = idType
            self.oldValue = oldValue
            self.newValue = newValue
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("removeAll")
        public var removeAll: Bool?

        public init(removeAll: Bool? = nil) {
            self.removeAll = removeAll
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers {
    public enum Reply {}
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var identifiers: [Twilio.Memory.IdentifierSet]?

        public init(identifiers: [Twilio.Memory.IdentifierSet]? = nil) {
            self.identifiers = identifiers
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}
