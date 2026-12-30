public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Intelligence_Types

extension Twilio.Intelligence.Path.V2 {
    public struct Transcript: Sendable {
        package let contract: TwilioIntelligenceContracts.API
        package let transcriptSid: String
    }
}

extension Twilio.Intelligence.Path.V2 {
    public func transcript(_ transcriptSid: String) -> Twilio.Intelligence.Path.V2.Transcript { .init(contract: contract, transcriptSid: transcriptSid) }
}

extension Twilio.Intelligence.Path.V2.Transcript {
    public func get() async throws(Twilio.Intelligence.Failure) -> Twilio.Intelligence.Transcript { try await self.contract.v2.transcripts.get(transcriptSid: self.transcriptSid).body }

    public func delete() async throws(Twilio.Intelligence.Failure) { _ = try await self.contract.v2.transcripts.delete(transcriptSid: self.transcriptSid) }

    public func getReply() async throws(Twilio.Intelligence.Failure) -> HTTP.Reply.Message<TwilioIntelligenceContracts.API.V2.Transcripts.Reply.GetHeaders, Twilio.Intelligence.Transcript> {
        try await self.contract.v2.transcripts.get(transcriptSid: self.transcriptSid)
    }

    public func deleteReply() async throws(Twilio.Intelligence.Failure) -> HTTP.Reply.Message<TwilioIntelligenceContracts.API.V2.Transcripts.Reply.DeleteHeaders, HTTP.Reply.Nothing> {
        try await self.contract.v2.transcripts.delete(transcriptSid: self.transcriptSid)
    }
}
