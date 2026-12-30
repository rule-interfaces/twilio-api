public import Twilio_API_Intelligence_Types

extension Twilio.Intelligence.Path.V2.Transcript.Sentences {
    public struct Encrypted: Sendable {
        package let contract: TwilioIntelligenceContracts.API
        package let transcriptSid: String
    }
}

extension Twilio.Intelligence.Path.V2.Transcript.Sentences {
    public var encrypted: Twilio.Intelligence.Path.V2.Transcript.Sentences.Encrypted { .init(contract: contract, transcriptSid: transcriptSid) }
}

extension Twilio.Intelligence.Path.V2.Transcript.Sentences.Encrypted {
    public func get(redacted: Bool? = nil) async throws(Twilio.Intelligence.Failure) -> Twilio.Intelligence.TranscriptEncryptedSentences {
        try await self.contract.v2.transcripts.sentences.encrypted.get(
            transcriptSid: self.transcriptSid,
            TwilioIntelligenceContracts.API.V2.Transcripts.Sentences.Encrypted.Request.GetQuery(redacted: redacted)
        )
    }
}
