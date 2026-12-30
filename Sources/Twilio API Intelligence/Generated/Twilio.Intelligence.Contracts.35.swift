public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Intelligence_Types

extension Twilio.Intelligence.Path.V2.Transcript {
    public struct OperatorResults: Sendable {
        package let contract: TwilioIntelligenceContracts.API
        package let transcriptSid: String
    }
}

extension Twilio.Intelligence.Path.V2.Transcript {
    public var operatorResults: Twilio.Intelligence.Path.V2.Transcript.OperatorResults { .init(contract: contract, transcriptSid: transcriptSid) }
}

extension Twilio.Intelligence.Path.V2.Transcript.OperatorResults {
    public func list(
        redacted: Bool? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Intelligence.Failure) -> TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Reply.List {
        try await self.contract.v2.transcripts.operatorResults.list(
            transcriptSid: self.transcriptSid,
            TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Request.ListQuery(redacted: redacted, pageSize: pageSize, page: page, pageToken: pageToken)
        ).body
    }

    public func listReply(
        redacted: Bool? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Intelligence.Failure)
        -> HTTP.Reply.Message<TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Reply.ListHeaders, TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Reply.List>
    {
        try await self.contract.v2.transcripts.operatorResults.list(
            transcriptSid: self.transcriptSid,
            TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Request.ListQuery(redacted: redacted, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
