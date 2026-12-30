public import Twilio_API_Routes_Types

extension Twilio.Routes.Path.V2 {
    public struct Trunk: Sendable {
        package let contract: TwilioRoutesContracts.API
        package let sipTrunkDomain: String
    }
}

extension Twilio.Routes.Path.V2 {
    public func trunk(_ sipTrunkDomain: String) -> Twilio.Routes.Path.V2.Trunk { .init(contract: contract, sipTrunkDomain: sipTrunkDomain) }
}

extension Twilio.Routes.Path.V2.Trunk {
    public func get() async throws(Twilio.Routes.Failure) -> Twilio.Routes.V2Trunks { try await self.contract.v2.trunks.get(sipTrunkDomain: self.sipTrunkDomain) }

    public func update(voiceRegion: String? = nil, friendlyName: String? = nil) async throws(Twilio.Routes.Failure) -> Twilio.Routes.V2Trunks {
        try await self.contract.v2.trunks.update(sipTrunkDomain: self.sipTrunkDomain, TwilioRoutesContracts.API.V2.Trunks.Request.Update(voiceRegion: voiceRegion, friendlyName: friendlyName))
    }
}
