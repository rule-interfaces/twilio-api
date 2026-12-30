public import Twilio_API_Organizations_Types

extension Twilio.Organizations.Path {
    public struct Organization: Sendable {
        package let contract: TwilioOrganizationsContracts.API
        package let organizationSid: String
    }
}

extension Twilio.Organizations.Path {
    public func organization(_ organizationSid: String) -> Twilio.Organizations.Path.Organization { .init(contract: contract, organizationSid: organizationSid) }
}
