public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V1.Service {
    public struct AlphaSender: Sendable {
        package let contract: TwilioMessagingContracts.API
        package let serviceSid: String
        package let sid: String
    }
}

extension Twilio.Messaging.Path.V1.Service {
    public func alphaSender(_ sid: String) -> Twilio.Messaging.Path.V1.Service.AlphaSender { .init(contract: contract, serviceSid: serviceSid, sid: sid) }
}

extension Twilio.Messaging.Path.V1.Service.AlphaSender {
    public func get() async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1ServiceAlphaSender {
        try await self.contract.v1.services.alphaSenders.get(serviceSid: self.serviceSid, sid: self.sid)
    }

    public func delete() async throws(Twilio.Messaging.Failure) { try await self.contract.v1.services.alphaSenders.delete(serviceSid: self.serviceSid, sid: self.sid) }
}
