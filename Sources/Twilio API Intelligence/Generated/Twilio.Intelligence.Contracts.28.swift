public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Intelligence_Types

extension Twilio.Intelligence.Path.V2.Operators {
    public struct CustomStep: Sendable {
        package let contract: TwilioIntelligenceContracts.API
        package let sid: String
    }
}

extension Twilio.Intelligence.Path.V2.Operators {
    public func custom(_ sid: String) -> Twilio.Intelligence.Path.V2.Operators.CustomStep { .init(contract: contract, sid: sid) }
}

extension Twilio.Intelligence.Path.V2.Operators.CustomStep {
    public func get() async throws(Twilio.Intelligence.Failure) -> Twilio.Intelligence.CustomOperator { try await self.contract.v2.operators.custom.get(sid: self.sid).body }

    public func update(friendlyName: String, config: [String: String], ifMatch: String? = nil) async throws(Twilio.Intelligence.Failure) -> Twilio.Intelligence.CustomOperator {
        try await self.contract.v2.operators.custom.update(
            sid: self.sid,
            TwilioIntelligenceContracts.API.V2.Operators.Custom.Request.UpdateHeaders(ifMatch: ifMatch),
            TwilioIntelligenceContracts.API.V2.Operators.Custom.Request.Update(friendlyName: friendlyName, config: config)
        ).body
    }

    public func delete() async throws(Twilio.Intelligence.Failure) { _ = try await self.contract.v2.operators.custom.delete(sid: self.sid) }

    public func getReply() async throws(Twilio.Intelligence.Failure) -> HTTP.Reply.Message<TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply.GetHeaders, Twilio.Intelligence.CustomOperator> {
        try await self.contract.v2.operators.custom.get(sid: self.sid)
    }

    public func updateReply(
        friendlyName: String,
        config: [String: String],
        ifMatch: String? = nil
    ) async throws(Twilio.Intelligence.Failure) -> HTTP.Reply.Message<TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply.UpdateHeaders, Twilio.Intelligence.CustomOperator> {
        try await self.contract.v2.operators.custom.update(
            sid: self.sid,
            TwilioIntelligenceContracts.API.V2.Operators.Custom.Request.UpdateHeaders(ifMatch: ifMatch),
            TwilioIntelligenceContracts.API.V2.Operators.Custom.Request.Update(friendlyName: friendlyName, config: config)
        )
    }

    public func deleteReply() async throws(Twilio.Intelligence.Failure) -> HTTP.Reply.Message<TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply.DeleteHeaders, HTTP.Reply.Nothing> {
        try await self.contract.v2.operators.custom.delete(sid: self.sid)
    }
}
