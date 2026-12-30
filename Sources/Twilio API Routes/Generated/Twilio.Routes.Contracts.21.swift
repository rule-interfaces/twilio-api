public import Twilio_API_Routes_Types

extension Twilio.Routes.Path.V3 {
    public struct ShortCode: Sendable {
        package let contract: TwilioRoutesContracts.API
        package let isoCountryCode: String
        package let shortCode: String
    }
}

extension Twilio.Routes.Path.V3 {
    public func shortCode(_ isoCountryCode: String, _ shortCode: String) -> Twilio.Routes.Path.V3.ShortCode { .init(contract: contract, isoCountryCode: isoCountryCode, shortCode: shortCode) }
}

extension Twilio.Routes.Path.V3.ShortCode {
    public func get() async throws(Twilio.Routes.Failure) -> Twilio.Routes.V3ShortCode { try await self.contract.v3.shortCodes.get(isoCountryCode: self.isoCountryCode, shortCode: self.shortCode) }

    public func update(messagingRegion: String? = nil, friendlyName: String? = nil) async throws(Twilio.Routes.Failure) -> Twilio.Routes.V3ShortCode {
        try await self.contract.v3.shortCodes.update(
            isoCountryCode: self.isoCountryCode,
            shortCode: self.shortCode,
            TwilioRoutesContracts.API.V3.ShortCodes.Request.Update(messagingRegion: messagingRegion, friendlyName: friendlyName)
        )
    }
}
