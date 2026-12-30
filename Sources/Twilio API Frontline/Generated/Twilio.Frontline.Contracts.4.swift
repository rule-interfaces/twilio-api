public import Twilio_API_Frontline_Types

extension Twilio.Frontline {
    public struct Path: Sendable {
        package let contract: TwilioFrontlineContracts.API

        public init(_ api: TwilioFrontlineContracts.API) { contract = api }
    }
}
