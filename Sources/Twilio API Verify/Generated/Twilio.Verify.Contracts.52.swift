public import Twilio_API_Verify_Types

extension Twilio.Verify.Path.V2.Service {
    public struct Entity: Sendable {
        package let contract: TwilioVerifyContracts.API
        package let serviceSid: String
        package let identity: String
    }
}

extension Twilio.Verify.Path.V2.Service {
    public func entity(_ identity: String) -> Twilio.Verify.Path.V2.Service.Entity { .init(contract: contract, serviceSid: serviceSid, identity: identity) }
}

extension Twilio.Verify.Path.V2.Service.Entity {
    public func get() async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceEntity { try await self.contract.v2.services.entities.get(serviceSid: self.serviceSid, identity: self.identity) }

    public func delete() async throws(Twilio.Verify.Failure) { try await self.contract.v2.services.entities.delete(serviceSid: self.serviceSid, identity: self.identity) }
}
