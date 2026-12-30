public import Twilio_API_Proxy_Types

extension Twilio.Proxy.Path.V1.Service.Session {
    public struct Interaction: Sendable {
        package let contract: TwilioProxyContracts.API
        package let serviceSid: String
        package let sessionSid: String
        package let sid: String
    }
}

extension Twilio.Proxy.Path.V1.Service.Session {
    public func interaction(_ sid: String) -> Twilio.Proxy.Path.V1.Service.Session.Interaction { .init(contract: contract, serviceSid: serviceSid, sessionSid: sessionSid, sid: sid) }
}

extension Twilio.Proxy.Path.V1.Service.Session.Interaction {
    public func get() async throws(Twilio.Proxy.Failure) -> Twilio.Proxy.ServiceSessionInteraction {
        try await self.contract.v1.services.sessions.interactions.get(serviceSid: self.serviceSid, sessionSid: self.sessionSid, sid: self.sid)
    }

    public func delete() async throws(Twilio.Proxy.Failure) {
        try await self.contract.v1.services.sessions.interactions.delete(serviceSid: self.serviceSid, sessionSid: self.sessionSid, sid: self.sid)
    }
}
