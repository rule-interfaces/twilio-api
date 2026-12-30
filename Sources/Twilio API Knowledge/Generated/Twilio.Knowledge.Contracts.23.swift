public import Twilio_API_Knowledge_Types

extension Twilio.Knowledge.Path.V2.ControlPlane {
    public struct Operations: Sendable {
        package let contract: TwilioKnowledgeContracts.API
    }
}

extension Twilio.Knowledge.Path.V2.ControlPlane {
    public var operations: Twilio.Knowledge.Path.V2.ControlPlane.Operations { .init(contract: contract) }
}
