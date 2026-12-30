public import Twilio_API_Voice_Types

extension Twilio.Voice.Path {
    public struct V1: Sendable {
        package let contract: TwilioVoiceContracts.API
    }
}

extension Twilio.Voice.Path {
    public var v1: Twilio.Voice.Path.V1 { .init(contract: contract) }
}
