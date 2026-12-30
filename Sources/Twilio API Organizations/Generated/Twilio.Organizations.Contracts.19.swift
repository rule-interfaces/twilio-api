public import Twilio_API_Organizations_Types

extension Twilio.Organizations.Path.Organization {
    public struct Accounts: Sendable {
        package let contract: TwilioOrganizationsContracts.API
        package let organizationSid: String
    }
}

extension Twilio.Organizations.Path.Organization {
    public var accounts: Twilio.Organizations.Path.Organization.Accounts { .init(contract: contract, organizationSid: organizationSid) }
}

extension Twilio.Organizations.Path.Organization.Accounts {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil) async throws(Twilio.Organizations.Failure) -> Twilio.Organizations.PublicApiAccountResponsePage {
        try await self.contract.organizations.accounts.list(
            organizationSid: self.organizationSid,
            TwilioOrganizationsContracts.API.Organizations.Accounts.Request.ListQuery(pageSize: pageSize, pageToken: pageToken)
        )
    }
}
