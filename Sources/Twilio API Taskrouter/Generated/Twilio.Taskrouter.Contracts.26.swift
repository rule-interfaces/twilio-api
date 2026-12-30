public import Twilio_API_Taskrouter_Types

extension Twilio.Taskrouter {
    public struct Path: Sendable {
        package let contract: TwilioTaskrouterContracts.API

        public init(_ api: TwilioTaskrouterContracts.API) { contract = api }
    }
}
