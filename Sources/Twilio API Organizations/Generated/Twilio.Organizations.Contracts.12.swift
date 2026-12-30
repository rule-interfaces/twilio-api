public import Twilio_API_Organizations_Types

extension Twilio.Organizations.Path {
    public struct V1: Sendable {
        package let contract: TwilioOrganizationsContracts.API
    }
}

extension Twilio.Organizations.Path {
    public var v1: Twilio.Organizations.Path.V1 { .init(contract: contract) }
}
