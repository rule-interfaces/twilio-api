public import Twilio_API_Preview_Types

extension Twilio.Preview.Path.Wireless.Sim {
    public struct Usage: Sendable {
        package let contract: TwilioPreviewContracts.API
        package let simSid: String
    }
}

extension Twilio.Preview.Path.Wireless.Sim {
    public var usage: Twilio.Preview.Path.Wireless.Sim.Usage { .init(contract: contract, simSid: simSid) }
}

extension Twilio.Preview.Path.Wireless.Sim.Usage {
    public func get(end: String? = nil, start: String? = nil) async throws(Twilio.Preview.Failure) -> Twilio.Preview.WirelessSimUsage {
        try await self.contract.wireless.sims.usage.get(simSid: self.simSid, TwilioPreviewContracts.API.Wireless.Sims.Usage.Request.GetQuery(end: end, start: start))
    }
}
