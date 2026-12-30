public import Twilio_API_Intelligence_Types

extension Twilio.Intelligence.Path.V2.Transcript.OperatorResults {
    public struct Encrypted: Sendable {
        package let contract: TwilioIntelligenceContracts.API
        package let transcriptSid: String
    }
}

extension Twilio.Intelligence.Path.V2.Transcript.OperatorResults {
    public var encrypted: Twilio.Intelligence.Path.V2.Transcript.OperatorResults.Encrypted { .init(contract: contract, transcriptSid: transcriptSid) }
}

extension Twilio.Intelligence.Path.V2.Transcript.OperatorResults.Encrypted {
    public func get(redacted: Bool? = nil) async throws(Twilio.Intelligence.Failure) -> Twilio.Intelligence.TranscriptEncryptedOperatorResults {
        try await self.contract.v2.transcripts.operatorResults.encrypted.get(
            transcriptSid: self.transcriptSid,
            TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Encrypted.Request.GetQuery(redacted: redacted)
        )
    }
}
