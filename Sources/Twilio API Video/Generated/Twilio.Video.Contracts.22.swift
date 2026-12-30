public import Twilio_API_Video_Types

extension Twilio.Video.Path.V1 {
    public struct CompositionSettings: Sendable {
        package let contract: TwilioVideoContracts.API
    }
}

extension Twilio.Video.Path.V1 {
    public var compositionSettings: Twilio.Video.Path.V1.CompositionSettings { .init(contract: contract) }
}
