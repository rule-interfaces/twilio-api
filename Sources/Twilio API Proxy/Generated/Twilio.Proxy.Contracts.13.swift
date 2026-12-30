public import Coder
public import IETF_RFC_3339
public import Twilio_API_Proxy_Types

extension Twilio.Proxy.Path.V1.Service {
    public struct Sessions: Sendable {
        package let contract: TwilioProxyContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Proxy.Path.V1.Service {
    public var sessions: Twilio.Proxy.Path.V1.Service.Sessions { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.Proxy.Path.V1.Service.Sessions {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Proxy.Failure) -> TwilioProxyContracts.API.V1.Services.Sessions.Reply.List {
        try await self.contract.v1.services.sessions.list(
            serviceSid: self.serviceSid,
            TwilioProxyContracts.API.V1.Services.Sessions.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        uniqueName: String? = nil,
        dateExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        ttl: Int64? = nil,
        mode: TwilioProxyContracts.API.V1.Services.Sessions.Request.Create.Mode? = nil,
        status: TwilioProxyContracts.API.V1.Services.Sessions.Request.Create.Status? = nil,
        participants: [[String: String]]? = nil
    ) async throws(Twilio.Proxy.Failure) -> Twilio.Proxy.ServiceSession {
        try await self.contract.v1.services.sessions.create(
            serviceSid: self.serviceSid,
            TwilioProxyContracts.API.V1.Services.Sessions.Request.Create(uniqueName: uniqueName, dateExpiry: dateExpiry, ttl: ttl, mode: mode, status: status, participants: participants)
        )
    }
}
