public import Twilio_API_Knowledge_Types

extension Twilio.Knowledge.Path {
    public struct V1: Sendable {
        package let contract: TwilioKnowledgeContracts.API
    }
}

extension Twilio.Knowledge.Path {
    public var v1: Twilio.Knowledge.Path.V1 { .init(contract: contract) }
}
