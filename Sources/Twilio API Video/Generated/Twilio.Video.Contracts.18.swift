public import Twilio_API_Video_Types

extension Twilio.Video {
    public struct Path: Sendable {
        package let contract: TwilioVideoContracts.API

        public init(_ api: TwilioVideoContracts.API) { contract = api }
    }
}
