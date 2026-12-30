public import Twilio_API_Routes_Types

extension Twilio.Routes.Path.V2 {
    public struct SipDomain: Sendable {
        package let contract: TwilioRoutesContracts.API
        package let sipDomain: String
    }
}

extension Twilio.Routes.Path.V2 {
    public func sipDomain(_ sipDomain: String) -> Twilio.Routes.Path.V2.SipDomain { .init(contract: contract, sipDomain: sipDomain) }
}

extension Twilio.Routes.Path.V2.SipDomain {
    public func get() async throws(Twilio.Routes.Failure) -> Twilio.Routes.V2SipDomain { try await self.contract.v2.sipDomains.get(sipDomain: self.sipDomain) }

    public func update(voiceRegion: String? = nil, friendlyName: String? = nil) async throws(Twilio.Routes.Failure) -> Twilio.Routes.V2SipDomain {
        try await self.contract.v2.sipDomains.update(sipDomain: self.sipDomain, TwilioRoutesContracts.API.V2.SipDomains.Request.Update(voiceRegion: voiceRegion, friendlyName: friendlyName))
    }
}
