public import Twilio_API_Organizations_Types

extension Twilio.Organizations.Path {
    public struct Organizations: Sendable {
        package let contract: TwilioOrganizationsContracts.API
    }
}

extension Twilio.Organizations.Path {
    public var organizations: Twilio.Organizations.Path.Organizations { .init(contract: contract) }
}
