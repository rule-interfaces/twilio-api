public import Twilio_API_Video_Types

extension Twilio.Video.Path.V1 {
    public struct RecordingSettings: Sendable {
        package let contract: TwilioVideoContracts.API
    }
}

extension Twilio.Video.Path.V1 {
    public var recordingSettings: Twilio.Video.Path.V1.RecordingSettings { .init(contract: contract) }
}
