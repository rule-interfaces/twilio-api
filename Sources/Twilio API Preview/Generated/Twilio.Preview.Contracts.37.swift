public import Twilio_API_Preview_Types

extension Twilio.Preview.Path.Wireless {
    public struct RatePlan: Sendable {
        package let contract: TwilioPreviewContracts.API
        package let sid: String
    }
}

extension Twilio.Preview.Path.Wireless {
    public func ratePlan(_ sid: String) -> Twilio.Preview.Path.Wireless.RatePlan { .init(contract: contract, sid: sid) }
}

extension Twilio.Preview.Path.Wireless.RatePlan {
    public func get() async throws(Twilio.Preview.Failure) -> Twilio.Preview.WirelessRatePlan { try await self.contract.wireless.ratePlans.get(sid: self.sid) }

    public func update(uniqueName: String? = nil, friendlyName: String? = nil) async throws(Twilio.Preview.Failure) -> Twilio.Preview.WirelessRatePlan {
        try await self.contract.wireless.ratePlans.update(sid: self.sid, TwilioPreviewContracts.API.Wireless.RatePlans.Request.Update(uniqueName: uniqueName, friendlyName: friendlyName))
    }

    public func delete() async throws(Twilio.Preview.Failure) { try await self.contract.wireless.ratePlans.delete(sid: self.sid) }
}
