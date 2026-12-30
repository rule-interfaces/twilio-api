public import Twilio_API_Organizations_Types

extension Twilio.Organizations.Path.Organization {
    public struct RoleAssignments: Sendable {
        package let contract: TwilioOrganizationsContracts.API
        package let organizationSid: String
    }
}

extension Twilio.Organizations.Path.Organization {
    public var roleAssignments: Twilio.Organizations.Path.Organization.RoleAssignments { .init(contract: contract, organizationSid: organizationSid) }
}

extension Twilio.Organizations.Path.Organization.RoleAssignments {
    public func list(
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        identity: String? = nil,
        scope: String? = nil,
        resourceType: String? = nil,
        resourceId: String? = nil
    ) async throws(Twilio.Organizations.Failure) -> Twilio.Organizations.PublicApiCreateRoleAssignmentResponsePage {
        try await self.contract.organizations.roleAssignments.list(
            organizationSid: self.organizationSid,
            TwilioOrganizationsContracts.API.Organizations.RoleAssignments.Request.ListQuery(
                pageSize: pageSize,
                pageToken: pageToken,
                identity: identity,
                scope: scope,
                resourceType: resourceType,
                resourceId: resourceId
            )
        )
    }

    public func create(
        roleSid: String,
        scope: String,
        identity: String,
        resourceType: String? = nil,
        resourceId: String? = nil
    ) async throws(Twilio.Organizations.Failure) -> Twilio.Organizations.PublicApiRoleAssignmentResponse {
        try await self.contract.organizations.roleAssignments.create(
            organizationSid: self.organizationSid,
            TwilioOrganizationsContracts.API.Organizations.RoleAssignments.Request.Create(roleSid: roleSid, scope: scope, identity: identity, resourceType: resourceType, resourceId: resourceId)
        )
    }
}
