public import Twilio_API_Preview_Types

extension Twilio.Preview {
    public struct Path: Sendable {
        package let contract: TwilioPreviewContracts.API

        public init(_ api: TwilioPreviewContracts.API) { contract = api }
    }
}
