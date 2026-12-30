public import Twilio_API_Studio_Types

extension Twilio.Studio.Path {
    public struct V1: Sendable {
        package let contract: TwilioStudioContracts.API
    }
}

extension Twilio.Studio.Path {
    public var v1: Twilio.Studio.Path.V1 { .init(contract: contract) }
}
