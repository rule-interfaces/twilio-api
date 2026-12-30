public import Twilio_API_Organizations_Types

extension Twilio.Organizations.Path.Organization.Scim {
    public struct User: Sendable {
        package let contract: TwilioOrganizationsContracts.API
        package let organizationSid: String
        package let userSid: String
    }
}

extension Twilio.Organizations.Path.Organization.Scim {
    public func user(_ userSid: String) -> Twilio.Organizations.Path.Organization.Scim.User { .init(contract: contract, organizationSid: organizationSid, userSid: userSid) }
}

extension Twilio.Organizations.Path.Organization.Scim.User {
    public func get() async throws(Twilio.Organizations.Failure) -> Twilio.Organizations.ScimUser {
        try await self.contract.organizations.scim.users.get(organizationSid: self.organizationSid, userSid: self.userSid)
    }

    public func update(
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
        meta: Twilio.Organizations.ScimMeta? = nil,
        ifMatch: String? = nil
    ) async throws(Twilio.Organizations.Failure) -> Twilio.Organizations.ScimUser {
        try await self.contract.organizations.scim.users.update(
            organizationSid: self.organizationSid,
            userSid: self.userSid,
            TwilioOrganizationsContracts.API.Organizations.Scim.Users.Request.UpdateHeaders(ifMatch: ifMatch),
            TwilioOrganizationsContracts.API.Organizations.Scim.Users.Request.Update(
                userName: userName,
                id: id,
                externalId: externalId,
                displayName: displayName,
                name: name,
                emails: emails,
                active: active,
                locale: locale,
                timezone: timezone,
                schemas: schemas,
                meta: meta
            )
        )
    }

    public func patch(
        schemas: [String]? = nil,
        operations: [Twilio.Organizations.ScimPatchOperation]? = nil,
        ifMatch: String? = nil
    ) async throws(Twilio.Organizations.Failure) -> Twilio.Organizations.ScimUser {
        try await self.contract.organizations.scim.users.patch(
            organizationSid: self.organizationSid,
            userSid: self.userSid,
            TwilioOrganizationsContracts.API.Organizations.Scim.Users.Request.PatchHeaders(ifMatch: ifMatch),
            TwilioOrganizationsContracts.API.Organizations.Scim.Users.Request.Patch(schemas: schemas, operations: operations)
        )
    }

    public func delete() async throws(Twilio.Organizations.Failure) { try await self.contract.organizations.scim.users.delete(organizationSid: self.organizationSid, userSid: self.userSid) }
}
