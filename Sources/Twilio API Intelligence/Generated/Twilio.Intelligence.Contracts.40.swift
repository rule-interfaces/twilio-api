public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Intelligence_Types

extension Twilio.Intelligence.Path.V2.Transcript {
    public struct OperatorResult: Sendable {
        package let contract: TwilioIntelligenceContracts.API
        package let transcriptSid: String
        package let operatorSid: String
    }
}

extension Twilio.Intelligence.Path.V2.Transcript {
    public func operatorResult(_ operatorSid: String) -> Twilio.Intelligence.Path.V2.Transcript.OperatorResult { .init(contract: contract, transcriptSid: transcriptSid, operatorSid: operatorSid) }
}

extension Twilio.Intelligence.Path.V2.Transcript.OperatorResult {
    public func get(redacted: Bool? = nil) async throws(Twilio.Intelligence.Failure) -> Twilio.Intelligence.TranscriptOperatorResult {
        try await self.contract.v2.transcripts.operatorResults.get(
            transcriptSid: self.transcriptSid,
            operatorSid: self.operatorSid,
            TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Request.GetQuery(redacted: redacted)
        ).body
    }

    public func getReply(
        redacted: Bool? = nil
    ) async throws(Twilio.Intelligence.Failure) -> HTTP.Reply.Message<TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Reply.GetHeaders, Twilio.Intelligence.TranscriptOperatorResult> {
        try await self.contract.v2.transcripts.operatorResults.get(
            transcriptSid: self.transcriptSid,
            operatorSid: self.operatorSid,
            TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Request.GetQuery(redacted: redacted)
        )
    }
}
