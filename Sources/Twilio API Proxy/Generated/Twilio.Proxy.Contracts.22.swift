public import Twilio_API_Proxy_Types

extension Twilio.Proxy.Path.V1.Service {
    public struct PhoneNumber: Sendable {
        package let contract: TwilioProxyContracts.API
        package let serviceSid: String
        package let sid: String
    }
}

extension Twilio.Proxy.Path.V1.Service {
    public func phoneNumber(_ sid: String) -> Twilio.Proxy.Path.V1.Service.PhoneNumber { .init(contract: contract, serviceSid: serviceSid, sid: sid) }
}

extension Twilio.Proxy.Path.V1.Service.PhoneNumber {
    public func get() async throws(Twilio.Proxy.Failure) -> Twilio.Proxy.ServicePhoneNumber { try await self.contract.v1.services.phoneNumbers.get(serviceSid: self.serviceSid, sid: self.sid) }

    public func update(isReserved: Bool? = nil) async throws(Twilio.Proxy.Failure) -> Twilio.Proxy.ServicePhoneNumber {
        try await self.contract.v1.services.phoneNumbers.update(serviceSid: self.serviceSid, sid: self.sid, TwilioProxyContracts.API.V1.Services.PhoneNumbers.Request.Update(isReserved: isReserved))
    }

    public func delete() async throws(Twilio.Proxy.Failure) { try await self.contract.v1.services.phoneNumbers.delete(serviceSid: self.serviceSid, sid: self.sid) }
}
