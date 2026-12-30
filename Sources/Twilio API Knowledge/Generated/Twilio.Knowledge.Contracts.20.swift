public import Twilio_API_Knowledge_Types

extension Twilio.Knowledge.Path.V2 {
    public struct KnowledgeBases: Sendable {
        package let contract: TwilioKnowledgeContracts.API
    }
}

extension Twilio.Knowledge.Path.V2 {
    public var knowledgeBases: Twilio.Knowledge.Path.V2.KnowledgeBases { .init(contract: contract) }
}
