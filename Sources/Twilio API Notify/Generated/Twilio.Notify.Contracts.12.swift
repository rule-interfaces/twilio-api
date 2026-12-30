public import Twilio_API_Notify_Types

extension Twilio.Notify.Path.V1.Service {
    public struct Binding: Sendable {
        package let contract: TwilioNotifyContracts.API
        package let serviceSid: String
        package let sid: String
    }
}

extension Twilio.Notify.Path.V1.Service {
    public func binding(_ sid: String) -> Twilio.Notify.Path.V1.Service.Binding { .init(contract: contract, serviceSid: serviceSid, sid: sid) }
}

extension Twilio.Notify.Path.V1.Service.Binding {
    public func get() async throws(Twilio.Notify.Failure) -> Twilio.Notify.ServiceBinding { try await self.contract.v1.services.bindings.get(serviceSid: self.serviceSid, sid: self.sid) }

    public func delete() async throws(Twilio.Notify.Failure) { try await self.contract.v1.services.bindings.delete(serviceSid: self.serviceSid, sid: self.sid) }
}
