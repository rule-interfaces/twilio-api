public import Twilio_API_Taskrouter_Types

extension Twilio.Taskrouter.Path {
    public struct V1: Sendable {
        package let contract: TwilioTaskrouterContracts.API
    }
}

extension Twilio.Taskrouter.Path {
    public var v1: Twilio.Taskrouter.Path.V1 { .init(contract: contract) }
}
