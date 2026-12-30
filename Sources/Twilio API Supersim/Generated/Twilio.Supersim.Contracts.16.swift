public import Twilio_API_Supersim_Types

extension Twilio.Supersim.Path {
    public struct V1: Sendable {
        package let contract: TwilioSupersimContracts.API
    }
}

extension Twilio.Supersim.Path {
    public var v1: Twilio.Supersim.Path.V1 { .init(contract: contract) }
}
