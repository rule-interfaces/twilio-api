public import Twilio_API_Knowledge_Types

extension Twilio.Knowledge {
    public struct Path: Sendable {
        package let contract: TwilioKnowledgeContracts.API

        public init(_ api: TwilioKnowledgeContracts.API) { contract = api }
    }
}
