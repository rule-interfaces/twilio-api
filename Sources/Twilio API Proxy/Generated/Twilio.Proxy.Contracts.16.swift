public import Twilio_API_Proxy_Types

extension Twilio.Proxy.Path.V1.Service.Session {
    public struct Interactions: Sendable {
        package let contract: TwilioProxyContracts.API
        package let serviceSid: String
        package let sessionSid: String
    }
}

extension Twilio.Proxy.Path.V1.Service.Session {
    public var interactions: Twilio.Proxy.Path.V1.Service.Session.Interactions { .init(contract: contract, serviceSid: serviceSid, sessionSid: sessionSid) }
}

extension Twilio.Proxy.Path.V1.Service.Session.Interactions {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Proxy.Failure) -> TwilioProxyContracts.API.V1.Services.Sessions.Interactions.Reply.List {
        try await self.contract.v1.services.sessions.interactions.list(
            serviceSid: self.serviceSid,
            sessionSid: self.sessionSid,
            TwilioProxyContracts.API.V1.Services.Sessions.Interactions.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
