public import Twilio_API_Proxy_Types

extension Twilio.Proxy.Path.V1.Service.Session.Participant {
    public struct MessageInteraction: Sendable {
        package let contract: TwilioProxyContracts.API
        package let serviceSid: String
        package let sessionSid: String
        package let participantSid: String
        package let sid: String
    }
}

extension Twilio.Proxy.Path.V1.Service.Session.Participant {
    public func messageInteraction(_ sid: String) -> Twilio.Proxy.Path.V1.Service.Session.Participant.MessageInteraction {
        .init(contract: contract, serviceSid: serviceSid, sessionSid: sessionSid, participantSid: participantSid, sid: sid)
    }
}

extension Twilio.Proxy.Path.V1.Service.Session.Participant.MessageInteraction {
    public func get() async throws(Twilio.Proxy.Failure) -> Twilio.Proxy.ServiceSessionParticipantMessageInteraction {
        try await self.contract.v1.services.sessions.participants.messageInteractions.get(serviceSid: self.serviceSid, sessionSid: self.sessionSid, participantSid: self.participantSid, sid: self.sid)
    }
}
