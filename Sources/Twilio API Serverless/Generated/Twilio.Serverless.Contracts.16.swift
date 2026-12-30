public import Twilio_API_Serverless_Types

extension Twilio.Serverless {
    public struct Path: Sendable {
        package let contract: TwilioServerlessContracts.API

        public init(_ api: TwilioServerlessContracts.API) { contract = api }
    }
}
