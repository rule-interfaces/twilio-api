public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Intelligence_Types

extension Twilio.Intelligence.Path.V2.Transcript {
    public struct Sentences: Sendable {
        package let contract: TwilioIntelligenceContracts.API
        package let transcriptSid: String
    }
}

extension Twilio.Intelligence.Path.V2.Transcript {
    public var sentences: Twilio.Intelligence.Path.V2.Transcript.Sentences { .init(contract: contract, transcriptSid: transcriptSid) }
}

extension Twilio.Intelligence.Path.V2.Transcript.Sentences {
    public func list(
        redacted: Bool? = nil,
        wordTimestamps: Bool? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Intelligence.Failure) -> TwilioIntelligenceContracts.API.V2.Transcripts.Sentences.Reply.List {
        try await self.contract.v2.transcripts.sentences.list(
            transcriptSid: self.transcriptSid,
            TwilioIntelligenceContracts.API.V2.Transcripts.Sentences.Request.ListQuery(redacted: redacted, wordTimestamps: wordTimestamps, pageSize: pageSize, page: page, pageToken: pageToken)
        ).body
    }

    public func listReply(
        redacted: Bool? = nil,
        wordTimestamps: Bool? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Intelligence.Failure)
        -> HTTP.Reply.Message<TwilioIntelligenceContracts.API.V2.Transcripts.Sentences.Reply.ListHeaders, TwilioIntelligenceContracts.API.V2.Transcripts.Sentences.Reply.List>
    {
        try await self.contract.v2.transcripts.sentences.list(
            transcriptSid: self.transcriptSid,
            TwilioIntelligenceContracts.API.V2.Transcripts.Sentences.Request.ListQuery(redacted: redacted, wordTimestamps: wordTimestamps, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
