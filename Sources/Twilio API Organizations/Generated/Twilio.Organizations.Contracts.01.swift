import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_API_Organizations_Types

extension TwilioOrganizationsContracts.API.Organizations.Scim {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func list(
                organizationSid: String,
                _ query: TwilioOrganizationsContracts.API.Organizations.Scim.Users.Request.ListQuery
            ) async throws(Twilio.Organizations.Failure) -> Twilio.Organizations.ScimUserPage
            func create(
                organizationSid: String,
                _ request: TwilioOrganizationsContracts.API.Organizations.Scim.Users.Request.Create
            ) async throws(Twilio.Organizations.Failure) -> Twilio.Organizations.ScimUser
            func get(organizationSid: String, userSid: String) async throws(Twilio.Organizations.Failure) -> Twilio.Organizations.ScimUser
            func update(
                organizationSid: String,
                userSid: String,
                _ headers: TwilioOrganizationsContracts.API.Organizations.Scim.Users.Request.UpdateHeaders,
                _ request: TwilioOrganizationsContracts.API.Organizations.Scim.Users.Request.Update
            ) async throws(Twilio.Organizations.Failure) -> Twilio.Organizations.ScimUser
            func patch(
                organizationSid: String,
                userSid: String,
                _ headers: TwilioOrganizationsContracts.API.Organizations.Scim.Users.Request.PatchHeaders,
                _ request: TwilioOrganizationsContracts.API.Organizations.Scim.Users.Request.Patch
            ) async throws(Twilio.Organizations.Failure) -> Twilio.Organizations.ScimUser
            func delete(organizationSid: String, userSid: String) async throws(Twilio.Organizations.Failure)
        }
    }
}

extension TwilioOrganizationsContracts.API.Organizations.Scim.Users: HTTP.Interface {}

extension TwilioOrganizationsContracts.API.Organizations.Scim.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "Organizations"
        \.organizationSid
        "scim/Users"
        HTTP.Query.form(TwilioOrganizationsContracts.API.Organizations.Scim.Users.Request.ListQuery.self)
    }
}

extension TwilioOrganizationsContracts.API.Organizations.Scim.Users.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "Organizations"
        \.organizationSid
        "scim/Users"
        HTTP.Body.json(TwilioOrganizationsContracts.API.Organizations.Scim.Users.Request.Create.self)
    }
}

extension TwilioOrganizationsContracts.API.Organizations.Scim.Users.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "Organizations"
        \.organizationSid
        "scim/Users"
        \.userSid
    }
}

extension TwilioOrganizationsContracts.API.Organizations.Scim.Users.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "Organizations"
        \.organizationSid
        "scim/Users"
        \.userSid
        HTTP.Header.record(TwilioOrganizationsContracts.API.Organizations.Scim.Users.Request.UpdateHeaders.self)
        HTTP.Body.json(TwilioOrganizationsContracts.API.Organizations.Scim.Users.Request.Update.self)
    }
}

extension TwilioOrganizationsContracts.API.Organizations.Scim.Users.Patch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "Organizations"
        \.organizationSid
        "scim/Users"
        \.userSid
        HTTP.Header.record(TwilioOrganizationsContracts.API.Organizations.Scim.Users.Request.PatchHeaders.self)
        HTTP.Body.json(TwilioOrganizationsContracts.API.Organizations.Scim.Users.Request.Patch.self)
    }
}

extension TwilioOrganizationsContracts.API.Organizations.Scim.Users.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "Organizations"
        \.organizationSid
        "scim/Users"
        \.userSid
    }
}

extension TwilioOrganizationsContracts.API.Organizations.Scim.Users {
    public enum Request {}
}

extension TwilioOrganizationsContracts.API.Organizations.Scim.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?

        public init(filter: String? = nil) {
            self.filter = filter
        }
    }
}

extension TwilioOrganizationsContracts.API.Organizations.Scim.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("userName")
        public var userName: String
        public var id: String?
        @Named("externalId")
        public var externalId: String?
        @Named("displayName")
        public var displayName: String?
        public var name: Twilio.Organizations.ScimName?
        public var emails: [Twilio.Organizations.ScimEmailAddress]?
        public var active: Bool?
        public var locale: String?
        public var timezone: String?
        public var schemas: [String]?
        public var meta: Twilio.Organizations.ScimMeta?

        public init(
            userName: String,
            id: String? = nil,
            externalId: String? = nil,
            displayName: String? = nil,
            name: Twilio.Organizations.ScimName? = nil,
            emails: [Twilio.Organizations.ScimEmailAddress]? = nil,
            active: Bool? = nil,
            locale: String? = nil,
            timezone: String? = nil,
            schemas: [String]? = nil,
            meta: Twilio.Organizations.ScimMeta? = nil
        ) {
            self.userName = userName
            self.id = id
            self.externalId = externalId
            self.displayName = displayName
            self.name = name
            self.emails = emails
            self.active = active
            self.locale = locale
            self.timezone = timezone
            self.schemas = schemas
            self.meta = meta
        }
    }
}

extension TwilioOrganizationsContracts.API.Organizations.Scim.Users.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension TwilioOrganizationsContracts.API.Organizations.Scim.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("userName")
        public var userName: String
        public var id: String?
        @Named("externalId")
        public var externalId: String?
        @Named("displayName")
        public var displayName: String?
        public var name: Twilio.Organizations.ScimName?
        public var emails: [Twilio.Organizations.ScimEmailAddress]?
        public var active: Bool?
        public var locale: String?
        public var timezone: String?
        public var schemas: [String]?
        public var meta: Twilio.Organizations.ScimMeta?

        public init(
            userName: String,
            id: String? = nil,
            externalId: String? = nil,
            displayName: String? = nil,
            name: Twilio.Organizations.ScimName? = nil,
            emails: [Twilio.Organizations.ScimEmailAddress]? = nil,
            active: Bool? = nil,
            locale: String? = nil,
            timezone: String? = nil,
            schemas: [String]? = nil,
            meta: Twilio.Organizations.ScimMeta? = nil
        ) {
            self.userName = userName
            self.id = id
            self.externalId = externalId
            self.displayName = displayName
            self.name = name
            self.emails = emails
            self.active = active
            self.locale = locale
            self.timezone = timezone
            self.schemas = schemas
            self.meta = meta
        }
    }
}

extension TwilioOrganizationsContracts.API.Organizations.Scim.Users.Request {
    public struct PatchHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension TwilioOrganizationsContracts.API.Organizations.Scim.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Patch: Hashable, Sendable, JSON.Coded {
        public var schemas: [String]?
        @Named("Operations")
        public var operations: [Twilio.Organizations.ScimPatchOperation]?

        public init(schemas: [String]? = nil, operations: [Twilio.Organizations.ScimPatchOperation]? = nil) {
            self.schemas = schemas
            self.operations = operations
        }
    }
}

extension TwilioOrganizationsContracts.API.Organizations.Scim.Users.Request.UpdateHeaders {
    public static var names: [String] { ["If-Match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifMatch: values.ifMatch)
    }

    public var values: Values { .init(ifMatch: ifMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioOrganizationsContracts.API.Organizations.Scim.Users.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Match")
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension TwilioOrganizationsContracts.API.Organizations.Scim.Users.Request.PatchHeaders {
    public static var names: [String] { ["If-Match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifMatch: values.ifMatch)
    }

    public var values: Values { .init(ifMatch: ifMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioOrganizationsContracts.API.Organizations.Scim.Users.Request.PatchHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Match")
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}
