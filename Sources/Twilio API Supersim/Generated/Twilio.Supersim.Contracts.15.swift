public import Twilio_API_Supersim_Types

extension Twilio.Supersim {
    public struct Path: Sendable {
        package let contract: TwilioSupersimContracts.API

        public init(_ api: TwilioSupersimContracts.API) { contract = api }
    }
}
