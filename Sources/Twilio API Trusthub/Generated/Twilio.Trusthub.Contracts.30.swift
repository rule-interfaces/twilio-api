public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path {
    public struct V1: Sendable {
        package let contract: TwilioTrusthubContracts.API
    }
}

extension Twilio.Trusthub.Path {
    public var v1: Twilio.Trusthub.Path.V1 { .init(contract: contract) }
}
