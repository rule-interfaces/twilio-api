public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V1.Service {
    public struct PhoneNumber: Sendable {
        package let contract: TwilioMessagingContracts.API
        package let serviceSid: String
        package let sid: String
    }
}

extension Twilio.Messaging.Path.V1.Service {
    public func phoneNumber(_ sid: String) -> Twilio.Messaging.Path.V1.Service.PhoneNumber { .init(contract: contract, serviceSid: serviceSid, sid: sid) }
}

extension Twilio.Messaging.Path.V1.Service.PhoneNumber {
    public func get() async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1ServicePhoneNumber {
        try await self.contract.v1.services.phoneNumbers.get(serviceSid: self.serviceSid, sid: self.sid)
    }

    public func delete() async throws(Twilio.Messaging.Failure) { try await self.contract.v1.services.phoneNumbers.delete(serviceSid: self.serviceSid, sid: self.sid) }
}
