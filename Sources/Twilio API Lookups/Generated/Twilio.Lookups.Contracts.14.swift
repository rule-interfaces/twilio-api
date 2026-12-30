public import Twilio_API_Lookups_Types

extension Twilio.Lookups {
    public struct Path: Sendable {
        package let contract: TwilioLookupsContracts.API

        public init(_ api: TwilioLookupsContracts.API) { contract = api }
    }
}
