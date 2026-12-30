public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Intelligence_Types

extension Twilio.Intelligence.Path.V2.Transcript {
    public struct Media: Sendable {
        package let contract: TwilioIntelligenceContracts.API
        package let transcriptSid: String
    }
}

extension Twilio.Intelligence.Path.V2.Transcript {
    public var media: Twilio.Intelligence.Path.V2.Transcript.Media { .init(contract: contract, transcriptSid: transcriptSid) }
}

extension Twilio.Intelligence.Path.V2.Transcript.Media {
    public func get(redacted: Bool? = nil) async throws(Twilio.Intelligence.Failure) -> Twilio.Intelligence.TranscriptMedia {
        try await self.contract.v2.transcripts.media.get(transcriptSid: self.transcriptSid, TwilioIntelligenceContracts.API.V2.Transcripts.Media.Request.GetQuery(redacted: redacted)).body
    }

    public func getReply(
        redacted: Bool? = nil
    ) async throws(Twilio.Intelligence.Failure) -> HTTP.Reply.Message<TwilioIntelligenceContracts.API.V2.Transcripts.Media.Reply.GetHeaders, Twilio.Intelligence.TranscriptMedia> {
        try await self.contract.v2.transcripts.media.get(transcriptSid: self.transcriptSid, TwilioIntelligenceContracts.API.V2.Transcripts.Media.Request.GetQuery(redacted: redacted))
    }
}
