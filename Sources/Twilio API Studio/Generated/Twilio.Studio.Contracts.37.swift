public import Twilio_API_Studio_Types

extension Twilio.Studio.Path {
    public struct V2: Sendable {
        package let contract: TwilioStudioContracts.API
    }
}

extension Twilio.Studio.Path {
    public var v2: Twilio.Studio.Path.V2 { .init(contract: contract) }
}
