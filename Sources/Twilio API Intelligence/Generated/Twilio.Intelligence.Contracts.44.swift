public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Intelligence_Types

extension Twilio.Intelligence.Path.V2 {
    public struct OperatorType: Sendable {
        package let contract: TwilioIntelligenceContracts.API
        package let sid: String
    }
}

extension Twilio.Intelligence.Path.V2 {
    public func operatorType(_ sid: String) -> Twilio.Intelligence.Path.V2.OperatorType { .init(contract: contract, sid: sid) }
}

extension Twilio.Intelligence.Path.V2.OperatorType {
    public func get() async throws(Twilio.Intelligence.Failure) -> Twilio.Intelligence.OperatorType { try await self.contract.v2.operatorTypes.get(sid: self.sid).body }

    public func getReply() async throws(Twilio.Intelligence.Failure) -> HTTP.Reply.Message<TwilioIntelligenceContracts.API.V2.OperatorTypes.Reply.GetHeaders, Twilio.Intelligence.OperatorType> {
        try await self.contract.v2.operatorTypes.get(sid: self.sid)
    }
}
