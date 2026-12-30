public import Twilio_API_Routes_Types

extension Twilio.Routes {
    public struct Path: Sendable {
        package let contract: TwilioRoutesContracts.API

        public init(_ api: TwilioRoutesContracts.API) { contract = api }
    }
}
