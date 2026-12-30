public import Twilio_API_Voice_Types

extension Twilio.Voice.Path.V1 {
    public struct DialingPermissions: Sendable {
        package let contract: TwilioVoiceContracts.API
    }
}

extension Twilio.Voice.Path.V1 {
    public var dialingPermissions: Twilio.Voice.Path.V1.DialingPermissions { .init(contract: contract) }
}
