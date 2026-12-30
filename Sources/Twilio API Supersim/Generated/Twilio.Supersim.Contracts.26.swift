public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3986
public import Twilio_API_Supersim_Types

extension Twilio.Supersim.Path.V1 {
    public struct Sim: Sendable {
        package let contract: TwilioSupersimContracts.API
        package let simSid: String
    }
}

extension Twilio.Supersim.Path.V1 {
    public func sim(_ simSid: String) -> Twilio.Supersim.Path.V1.Sim { .init(contract: contract, simSid: simSid) }
}

extension Twilio.Supersim.Path.V1.Sim {
    public func get() async throws(Twilio.Supersim.Failure) -> Twilio.Supersim.Sim { try await self.contract.v1.sims.get(simSid: self.simSid) }

    public func update(
        uniqueName: String? = nil,
        status: TwilioSupersimContracts.API.V1.Sims.Request.Update.Status? = nil,
        fleet: String? = nil,
        callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        callbackMethod: TwilioSupersimContracts.API.V1.Sims.Request.Update.CallbackMethod? = nil,
        accountSid: String? = nil
    ) async throws(Twilio.Supersim.Failure) -> Twilio.Supersim.Sim {
        try await self.contract.v1.sims.update(
            simSid: self.simSid,
            TwilioSupersimContracts.API.V1.Sims.Request.Update(uniqueName: uniqueName, status: status, fleet: fleet, callbackUrl: callbackUrl, callbackMethod: callbackMethod, accountSid: accountSid)
        ).body
    }

    public func updateReply(
        uniqueName: String? = nil,
        status: TwilioSupersimContracts.API.V1.Sims.Request.Update.Status? = nil,
        fleet: String? = nil,
        callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        callbackMethod: TwilioSupersimContracts.API.V1.Sims.Request.Update.CallbackMethod? = nil,
        accountSid: String? = nil
    ) async throws(Twilio.Supersim.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Twilio.Supersim.Sim> {
        try await self.contract.v1.sims.update(
            simSid: self.simSid,
            TwilioSupersimContracts.API.V1.Sims.Request.Update(uniqueName: uniqueName, status: status, fleet: fleet, callbackUrl: callbackUrl, callbackMethod: callbackMethod, accountSid: accountSid)
        )
    }
}
