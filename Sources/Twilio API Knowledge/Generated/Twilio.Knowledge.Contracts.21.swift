public import Twilio_API_Knowledge_Types

extension Twilio.Knowledge.Path.V2 {
    public struct ControlPlane: Sendable {
        package let contract: TwilioKnowledgeContracts.API
    }
}

extension Twilio.Knowledge.Path.V2 {
    public var controlPlane: Twilio.Knowledge.Path.V2.ControlPlane { .init(contract: contract) }
}
