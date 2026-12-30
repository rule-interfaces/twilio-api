public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Intelligence_Types

extension Twilio.Intelligence.Path.V2 {
    public struct Operator: Sendable {
        package let contract: TwilioIntelligenceContracts.API
        package let sid: String
    }
}

extension Twilio.Intelligence.Path.V2 {
    public func `operator`(_ sid: String) -> Twilio.Intelligence.Path.V2.Operator { .init(contract: contract, sid: sid) }
}

extension Twilio.Intelligence.Path.V2.Operator {
    public func get() async throws(Twilio.Intelligence.Failure) -> Twilio.Intelligence.Operator { try await self.contract.v2.operators.get(sid: self.sid).body }

    public func getReply() async throws(Twilio.Intelligence.Failure) -> HTTP.Reply.Message<TwilioIntelligenceContracts.API.V2.Operators.Reply.GetHeaders, Twilio.Intelligence.Operator> {
        try await self.contract.v2.operators.get(sid: self.sid)
    }
}
