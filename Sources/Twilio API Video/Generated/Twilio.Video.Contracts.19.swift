public import Twilio_API_Video_Types

extension Twilio.Video.Path {
    public struct V1: Sendable {
        package let contract: TwilioVideoContracts.API
    }
}

extension Twilio.Video.Path {
    public var v1: Twilio.Video.Path.V1 { .init(contract: contract) }
}
