public import Twilio_API_Wireless_Types

extension Twilio.Wireless.Path.V1 {
    public struct RatePlan: Sendable {
        package let contract: TwilioWirelessContracts.API
        package let sid: String
    }
}

extension Twilio.Wireless.Path.V1 {
    public func ratePlan(_ sid: String) -> Twilio.Wireless.Path.V1.RatePlan { .init(contract: contract, sid: sid) }
}

extension Twilio.Wireless.Path.V1.RatePlan {
    public func get() async throws(Twilio.Wireless.Failure) -> Twilio.Wireless.RatePlan { try await self.contract.v1.ratePlans.get(sid: self.sid) }

    public func update(uniqueName: String? = nil, friendlyName: String? = nil) async throws(Twilio.Wireless.Failure) -> Twilio.Wireless.RatePlan {
        try await self.contract.v1.ratePlans.update(sid: self.sid, TwilioWirelessContracts.API.V1.RatePlans.Request.Update(uniqueName: uniqueName, friendlyName: friendlyName))
    }

    public func delete() async throws(Twilio.Wireless.Failure) { try await self.contract.v1.ratePlans.delete(sid: self.sid) }
}
