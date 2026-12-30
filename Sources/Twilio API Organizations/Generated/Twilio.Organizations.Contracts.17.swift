public import Twilio_API_Organizations_Types

extension Twilio.Organizations.Path.Organization.Scim {
    public struct Users: Sendable {
        package let contract: TwilioOrganizationsContracts.API
        package let organizationSid: String
    }
}

extension Twilio.Organizations.Path.Organization.Scim {
    public var users: Twilio.Organizations.Path.Organization.Scim.Users { .init(contract: contract, organizationSid: organizationSid) }
}

extension Twilio.Organizations.Path.Organization.Scim.Users {
    public func list(filter: String? = nil) async throws(Twilio.Organizations.Failure) -> Twilio.Organizations.ScimUserPage {
        try await self.contract.organizations.scim.users.list(organizationSid: self.organizationSid, TwilioOrganizationsContracts.API.Organizations.Scim.Users.Request.ListQuery(filter: filter))
    }

    public func create(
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
    ) async throws(Twilio.Organizations.Failure) -> Twilio.Organizations.ScimUser {
        try await self.contract.organizations.scim.users.create(
            organizationSid: self.organizationSid,
            TwilioOrganizationsContracts.API.Organizations.Scim.Users.Request.Create(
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
}
