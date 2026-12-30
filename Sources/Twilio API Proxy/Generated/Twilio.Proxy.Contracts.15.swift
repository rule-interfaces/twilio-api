public import Coder
public import IETF_RFC_3339
public import Twilio_API_Proxy_Types

extension Twilio.Proxy.Path.V1.Service {
    public struct Session: Sendable {
        package let contract: TwilioProxyContracts.API
        package let serviceSid: String
        package let sessionSid: String
    }
}

extension Twilio.Proxy.Path.V1.Service {
    public func session(_ sessionSid: String) -> Twilio.Proxy.Path.V1.Service.Session { .init(contract: contract, serviceSid: serviceSid, sessionSid: sessionSid) }
}

extension Twilio.Proxy.Path.V1.Service.Session {
    public func get() async throws(Twilio.Proxy.Failure) -> Twilio.Proxy.ServiceSession { try await self.contract.v1.services.sessions.get(serviceSid: self.serviceSid, sessionSid: self.sessionSid) }

    public func update(
        dateExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        ttl: Int64? = nil,
        status: TwilioProxyContracts.API.V1.Services.Sessions.Request.Update.Status? = nil
    ) async throws(Twilio.Proxy.Failure) -> Twilio.Proxy.ServiceSession {
        try await self.contract.v1.services.sessions.update(
            serviceSid: self.serviceSid,
            sessionSid: self.sessionSid,
            TwilioProxyContracts.API.V1.Services.Sessions.Request.Update(dateExpiry: dateExpiry, ttl: ttl, status: status)
        )
    }

    public func delete() async throws(Twilio.Proxy.Failure) { try await self.contract.v1.services.sessions.delete(serviceSid: self.serviceSid, sessionSid: self.sessionSid) }
}
