public import Twilio_API_Proxy_Types

extension Twilio.Proxy.Path.V1.Service {
    public struct PhoneNumbers: Sendable {
        package let contract: TwilioProxyContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Proxy.Path.V1.Service {
    public var phoneNumbers: Twilio.Proxy.Path.V1.Service.PhoneNumbers { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.Proxy.Path.V1.Service.PhoneNumbers {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Proxy.Failure) -> TwilioProxyContracts.API.V1.Services.PhoneNumbers.Reply.List {
        try await self.contract.v1.services.phoneNumbers.list(
            serviceSid: self.serviceSid,
            TwilioProxyContracts.API.V1.Services.PhoneNumbers.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(sid: String? = nil, phoneNumber: String? = nil, isReserved: Bool? = nil) async throws(Twilio.Proxy.Failure) -> Twilio.Proxy.ServicePhoneNumber {
        try await self.contract.v1.services.phoneNumbers.create(
            serviceSid: self.serviceSid,
            TwilioProxyContracts.API.V1.Services.PhoneNumbers.Request.Create(sid: sid, phoneNumber: phoneNumber, isReserved: isReserved)
        )
    }
}
