public import Twilio_API_Organizations_Types

extension Twilio.Organizations.Path.Organization {
    public struct Account: Sendable {
        package let contract: TwilioOrganizationsContracts.API
        package let organizationSid: String
        package let accountSid: String
    }
}

extension Twilio.Organizations.Path.Organization {
    public func account(_ accountSid: String) -> Twilio.Organizations.Path.Organization.Account { .init(contract: contract, organizationSid: organizationSid, accountSid: accountSid) }
}

extension Twilio.Organizations.Path.Organization.Account {
    public func get() async throws(Twilio.Organizations.Failure) -> Twilio.Organizations.PublicApiAccountResponse {
        try await self.contract.organizations.accounts.get(organizationSid: self.organizationSid, accountSid: self.accountSid)
    }
}
