public import Coder
public import IETF_RFC_3986
public import Twilio_API_Proxy_Types

extension Twilio.Proxy.Path.V1.Service.Session.Participant {
    public struct MessageInteractions: Sendable {
        package let contract: TwilioProxyContracts.API
        package let serviceSid: String
        package let sessionSid: String
        package let participantSid: String
    }
}

extension Twilio.Proxy.Path.V1.Service.Session.Participant {
    public var messageInteractions: Twilio.Proxy.Path.V1.Service.Session.Participant.MessageInteractions {
        .init(contract: contract, serviceSid: serviceSid, sessionSid: sessionSid, participantSid: participantSid)
    }
}

extension Twilio.Proxy.Path.V1.Service.Session.Participant.MessageInteractions {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Proxy.Failure) -> TwilioProxyContracts.API.V1.Services.Sessions.Participants.MessageInteractions.Reply.List {
        try await self.contract.v1.services.sessions.participants.messageInteractions.list(
            serviceSid: self.serviceSid,
            sessionSid: self.sessionSid,
            participantSid: self.participantSid,
            TwilioProxyContracts.API.V1.Services.Sessions.Participants.MessageInteractions.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(body: String? = nil, mediaUrl: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil) async throws(Twilio.Proxy.Failure) -> Twilio.Proxy.ServiceSessionParticipantMessageInteraction {
        try await self.contract.v1.services.sessions.participants.messageInteractions.create(
            serviceSid: self.serviceSid,
            sessionSid: self.sessionSid,
            participantSid: self.participantSid,
            TwilioProxyContracts.API.V1.Services.Sessions.Participants.MessageInteractions.Request.Create(body: body, mediaUrl: mediaUrl)
        )
    }
}
