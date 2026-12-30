public import Twilio_API_Preview_Types

extension Twilio.Preview.Path {
    public struct HostedNumbers: Sendable {
        package let contract: TwilioPreviewContracts.API
    }
}

extension Twilio.Preview.Path {
    public var hostedNumbers: Twilio.Preview.Path.HostedNumbers { .init(contract: contract) }
}
