public import Twilio_API_Voice_Types

extension Twilio.Voice.Path.V1 {
    public struct Archives: Sendable {
        package let contract: TwilioVoiceContracts.API
    }
}

extension Twilio.Voice.Path.V1 {
    public var archives: Twilio.Voice.Path.V1.Archives { .init(contract: contract) }
}
