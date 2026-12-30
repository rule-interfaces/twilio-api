public import Twilio_API_Studio_Types

extension Twilio.Studio {
    public struct Path: Sendable {
        package let contract: TwilioStudioContracts.API

        public init(_ api: TwilioStudioContracts.API) { contract = api }
    }
}
