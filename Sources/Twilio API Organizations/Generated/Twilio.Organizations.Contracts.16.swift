public import Twilio_API_Organizations_Types

extension Twilio.Organizations.Path.Organization {
    public struct Scim: Sendable {
        package let contract: TwilioOrganizationsContracts.API
        package let organizationSid: String
    }
}

extension Twilio.Organizations.Path.Organization {
    public var scim: Twilio.Organizations.Path.Organization.Scim { .init(contract: contract, organizationSid: organizationSid) }
}
