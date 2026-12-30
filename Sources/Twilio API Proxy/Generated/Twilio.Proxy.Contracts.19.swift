public import Twilio_API_Proxy_Types

extension Twilio.Proxy.Path.V1.Service.Session {
    public struct Participant: Sendable {
        package let contract: TwilioProxyContracts.API
        package let serviceSid: String
        package let sessionSid: String
        package let participantSid: String
    }
}

extension Twilio.Proxy.Path.V1.Service.Session {
    public func participant(_ participantSid: String) -> Twilio.Proxy.Path.V1.Service.Session.Participant {
        .init(contract: contract, serviceSid: serviceSid, sessionSid: sessionSid, participantSid: participantSid)
    }
}

extension Twilio.Proxy.Path.V1.Service.Session.Participant {
    public func get() async throws(Twilio.Proxy.Failure) -> Twilio.Proxy.ServiceSessionParticipant {
        try await self.contract.v1.services.sessions.participants.get(serviceSid: self.serviceSid, sessionSid: self.sessionSid, participantSid: self.participantSid)
    }

    public func delete() async throws(Twilio.Proxy.Failure) {
        try await self.contract.v1.services.sessions.participants.delete(serviceSid: self.serviceSid, sessionSid: self.sessionSid, participantSid: self.participantSid)
    }
}
