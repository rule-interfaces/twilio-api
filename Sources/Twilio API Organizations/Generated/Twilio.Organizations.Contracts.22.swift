public import Twilio_API_Organizations_Types

extension Twilio.Organizations.Path.Organization {
    public struct RoleAssignment: Sendable {
        package let contract: TwilioOrganizationsContracts.API
        package let organizationSid: String
        package let roleAssignmentSid: String
    }
}

extension Twilio.Organizations.Path.Organization {
    public func roleAssignment(_ roleAssignmentSid: String) -> Twilio.Organizations.Path.Organization.RoleAssignment {
        .init(contract: contract, organizationSid: organizationSid, roleAssignmentSid: roleAssignmentSid)
    }
}

extension Twilio.Organizations.Path.Organization.RoleAssignment {
    public func delete() async throws(Twilio.Organizations.Failure) {
        try await self.contract.organizations.roleAssignments.delete(organizationSid: self.organizationSid, roleAssignmentSid: self.roleAssignmentSid)
    }
}
