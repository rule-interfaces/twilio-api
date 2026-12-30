public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V1.Service {
    public struct DestinationAlphaSender: Sendable {
        package let contract: TwilioMessagingContracts.API
        package let serviceSid: String
        package let sid: String
    }
}

extension Twilio.Messaging.Path.V1.Service {
    public func destinationAlphaSender(_ sid: String) -> Twilio.Messaging.Path.V1.Service.DestinationAlphaSender { .init(contract: contract, serviceSid: serviceSid, sid: sid) }
}

extension Twilio.Messaging.Path.V1.Service.DestinationAlphaSender {
    public func get() async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1ServiceDestinationAlphaSender {
        try await self.contract.v1.services.destinationAlphaSenders.get(serviceSid: self.serviceSid, sid: self.sid)
    }

    public func delete() async throws(Twilio.Messaging.Failure) { try await self.contract.v1.services.destinationAlphaSenders.delete(serviceSid: self.serviceSid, sid: self.sid) }
}
