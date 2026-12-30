public import Twilio_API_Knowledge_Types

extension Twilio.Knowledge.Path {
    public struct V2: Sendable {
        package let contract: TwilioKnowledgeContracts.API
    }
}

extension Twilio.Knowledge.Path {
    public var v2: Twilio.Knowledge.Path.V2 { .init(contract: contract) }
}
