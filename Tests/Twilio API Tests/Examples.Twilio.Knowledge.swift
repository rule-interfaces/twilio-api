import Twilio_API_Knowledge

extension Examples {
    static let knowledge: [String: Reading] = [
        "knowledge_v2 Knowledge": reading(Twilio.Knowledge.Knowledge.self),
        "knowledge_v2 KnowledgeChunkResult": reading(Twilio.Knowledge.KnowledgeChunkResult.self),
    ]
}
