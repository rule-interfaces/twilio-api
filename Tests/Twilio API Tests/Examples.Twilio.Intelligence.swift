import Twilio_API_Intelligence

extension Examples {
    static let intelligence: [String: Reading] = [
        "intelligence_v2 intelligence.v2.custom_operator": reading(Twilio.Intelligence.CustomOperator.self),
        "intelligence_v2 intelligence.v2.transcript.encrypted_operator_results": reading(Twilio.Intelligence.TranscriptEncryptedOperatorResults.self),
        "intelligence_v2 intelligence.v2.transcript.encrypted_sentences": reading(Twilio.Intelligence.TranscriptEncryptedSentences.self),
        "intelligence_v2 intelligence.v2.transcript.media": reading(Twilio.Intelligence.TranscriptMedia.self),
        "intelligence_v2 intelligence.v2.operator": reading(Twilio.Intelligence.Operator.self),
        "intelligence_v2 intelligence.v2.operator_attachment": reading(Twilio.Intelligence.OperatorAttachment.self),
        "intelligence_v2 intelligence.v2.operator_attachments": reading(Twilio.Intelligence.OperatorAttachments.self),
        "intelligence_v2 intelligence.v2.transcript.operator_result": reading(Twilio.Intelligence.TranscriptOperatorResult.self),
        "intelligence_v2 intelligence.v2.operator_type": reading(Twilio.Intelligence.OperatorType.self),
        "intelligence_v2 intelligence.v2.prebuilt_operator": reading(Twilio.Intelligence.PrebuiltOperator.self),
        "intelligence_v2 intelligence.v2.transcript.sentence": reading(Twilio.Intelligence.TranscriptSentence.self),
        "intelligence_v2 intelligence.v2.service": reading(Twilio.Intelligence.Service.self),
        "intelligence_v2 intelligence.v2.transcript": reading(Twilio.Intelligence.Transcript.self),
        "intelligence_v3 Rule": reading(Twilio.Intelligence.Rule.self),
        "intelligence_v3 IntelligenceConfiguration": reading(Twilio.Intelligence.IntelligenceConfiguration.self),
        "intelligence_v3 LanguageOperator": reading(Twilio.Intelligence.LanguageOperator.self),
        "intelligence_v3 OperatorTrainingExample": reading(Twilio.Intelligence.OperatorTrainingExample.self),
        "intelligence_v3 OperatorResultsResponseV1": reading(Twilio.Intelligence.OperatorResultsResponseV1.self),
        "intelligence_v3 ConversationListItem": reading(Twilio.Intelligence.ConversationListItem.self),
        "intelligence_v3 Participant": reading(Twilio.Intelligence.Participant.self),
        "intelligence_v3 Communication": reading(Twilio.Intelligence.Communication.self),
    ]
}
