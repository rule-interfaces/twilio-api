public import Twilio_API_Organizations_Types

extension Twilio.Organizations {
    public struct Path: Sendable {
        package let contract: TwilioOrganizationsContracts.API

        public init(_ api: TwilioOrganizationsContracts.API) { contract = api }
    }
}
