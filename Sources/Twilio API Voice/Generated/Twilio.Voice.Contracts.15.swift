public import Twilio_API_Voice_Types

extension Twilio.Voice {
    public struct Path: Sendable {
        package let contract: TwilioVoiceContracts.API

        public init(_ api: TwilioVoiceContracts.API) { contract = api }
    }
}
