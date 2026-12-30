public import Twilio_API_Proxy_Types

extension Twilio.Proxy.Path.V1.Service.Session {
    public struct Participants: Sendable {
        package let contract: TwilioProxyContracts.API
        package let serviceSid: String
        package let sessionSid: String
    }
}

extension Twilio.Proxy.Path.V1.Service.Session {
    public var participants: Twilio.Proxy.Path.V1.Service.Session.Participants { .init(contract: contract, serviceSid: serviceSid, sessionSid: sessionSid) }
}

extension Twilio.Proxy.Path.V1.Service.Session.Participants {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Proxy.Failure) -> TwilioProxyContracts.API.V1.Services.Sessions.Participants.Reply.List {
        try await self.contract.v1.services.sessions.participants.list(
            serviceSid: self.serviceSid,
            sessionSid: self.sessionSid,
            TwilioProxyContracts.API.V1.Services.Sessions.Participants.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        identifier: String,
        friendlyName: String? = nil,
        proxyIdentifier: String? = nil,
        proxyIdentifierSid: String? = nil
    ) async throws(Twilio.Proxy.Failure) -> Twilio.Proxy.ServiceSessionParticipant {
        try await self.contract.v1.services.sessions.participants.create(
            serviceSid: self.serviceSid,
            sessionSid: self.sessionSid,
            TwilioProxyContracts.API.V1.Services.Sessions.Participants.Request.Create(
                identifier: identifier,
                friendlyName: friendlyName,
                proxyIdentifier: proxyIdentifier,
                proxyIdentifierSid: proxyIdentifierSid
            )
        )
    }
}
