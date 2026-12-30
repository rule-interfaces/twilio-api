import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_API_Organizations_Types

extension TwilioOrganizationsContracts.API.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RoleAssignments: RoleAssignments.Interface, Sendable {
        public protocol Interface {
            func list(
                organizationSid: String,
                _ query: TwilioOrganizationsContracts.API.Organizations.RoleAssignments.Request.ListQuery
            ) async throws(Twilio.Organizations.Failure) -> Twilio.Organizations.PublicApiCreateRoleAssignmentResponsePage
            func create(
                organizationSid: String,
                _ request: TwilioOrganizationsContracts.API.Organizations.RoleAssignments.Request.Create
            ) async throws(Twilio.Organizations.Failure) -> Twilio.Organizations.PublicApiRoleAssignmentResponse
            func delete(organizationSid: String, roleAssignmentSid: String) async throws(Twilio.Organizations.Failure)
        }
    }
}

extension TwilioOrganizationsContracts.API.Organizations.RoleAssignments: HTTP.Interface {}

extension TwilioOrganizationsContracts.API.Organizations.RoleAssignments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "Organizations"
        \.organizationSid
        "RoleAssignments"
        HTTP.Query.form(TwilioOrganizationsContracts.API.Organizations.RoleAssignments.Request.ListQuery.self)
    }
}

extension TwilioOrganizationsContracts.API.Organizations.RoleAssignments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "Organizations"
        \.organizationSid
        "RoleAssignments"
        HTTP.Body.json(TwilioOrganizationsContracts.API.Organizations.RoleAssignments.Request.Create.self)
    }
}

extension TwilioOrganizationsContracts.API.Organizations.RoleAssignments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "Organizations"
        \.organizationSid
        "RoleAssignments"
        \.roleAssignmentSid
    }
}

extension TwilioOrganizationsContracts.API.Organizations.RoleAssignments {
    public enum Request {}
}

extension TwilioOrganizationsContracts.API.Organizations.RoleAssignments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("PageSize")
        public var pageSize: Int32?
        @Named("PageToken")
        public var pageToken: String?
        @Named("Identity")
        public var identity: String?
        @Named("Scope")
        public var scope: String?
        @Named("ResourceType")
        public var resourceType: String?
        @Named("ResourceId")
        public var resourceId: String?

        public init(pageSize: Int32? = nil, pageToken: String? = nil, identity: String? = nil, scope: String? = nil, resourceType: String? = nil, resourceId: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.identity = identity
            self.scope = scope
            self.resourceType = resourceType
            self.resourceId = resourceId
        }
    }
}

extension TwilioOrganizationsContracts.API.Organizations.RoleAssignments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var roleSid: String
        public var scope: String
        public var identity: String
        public var resourceType: String?
        public var resourceId: String?

        public init(roleSid: String, scope: String, identity: String, resourceType: String? = nil, resourceId: String? = nil) {
            self.roleSid = roleSid
            self.scope = scope
            self.identity = identity
            self.resourceType = resourceType
            self.resourceId = resourceId
        }
    }
}
