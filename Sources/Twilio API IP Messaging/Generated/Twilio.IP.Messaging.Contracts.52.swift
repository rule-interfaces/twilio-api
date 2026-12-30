public import Twilio_API_IP_Messaging_Types

extension Twilio.IP.Messaging.Path.V2.Service {
    public struct Binding: Sendable {
        package let contract: TwilioIPMessagingContracts.API
        package let serviceSid: String
        package let sid: String
    }
}

extension Twilio.IP.Messaging.Path.V2.Service {
    public func binding(_ sid: String) -> Twilio.IP.Messaging.Path.V2.Service.Binding { .init(contract: contract, serviceSid: serviceSid, sid: sid) }
}

extension Twilio.IP.Messaging.Path.V2.Service.Binding {
    public func get() async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V2ServiceBinding {
        try await self.contract.v2.services.bindings.get(serviceSid: self.serviceSid, sid: self.sid)
    }

    public func delete() async throws(Twilio.IP.Messaging.Failure) { try await self.contract.v2.services.bindings.delete(serviceSid: self.serviceSid, sid: self.sid) }
}
