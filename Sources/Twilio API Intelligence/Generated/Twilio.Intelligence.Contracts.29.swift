public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Intelligence_Types

extension Twilio.Intelligence.Path.V2.Operators {
    public struct PreBuiltStep: Sendable {
        package let contract: TwilioIntelligenceContracts.API
        package let sid: String
    }
}

extension Twilio.Intelligence.Path.V2.Operators {
    public func preBuilt(_ sid: String) -> Twilio.Intelligence.Path.V2.Operators.PreBuiltStep { .init(contract: contract, sid: sid) }
}

extension Twilio.Intelligence.Path.V2.Operators.PreBuiltStep {
    public func get() async throws(Twilio.Intelligence.Failure) -> Twilio.Intelligence.PrebuiltOperator { try await self.contract.v2.operators.preBuilt.get(sid: self.sid).body }

    public func getReply() async throws(Twilio.Intelligence.Failure)
        -> HTTP.Reply.Message<TwilioIntelligenceContracts.API.V2.Operators.PreBuilt.Reply.GetHeaders, Twilio.Intelligence.PrebuiltOperator>
    {
        try await self.contract.v2.operators.preBuilt.get(sid: self.sid)
    }
}
