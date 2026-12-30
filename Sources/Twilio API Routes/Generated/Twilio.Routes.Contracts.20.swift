public import Twilio_API_Routes_Types

extension Twilio.Routes.Path.V3 {
    public struct PhoneNumber: Sendable {
        package let contract: TwilioRoutesContracts.API
        package let phoneNumber: String
    }
}

extension Twilio.Routes.Path.V3 {
    public func phoneNumber(_ phoneNumber: String) -> Twilio.Routes.Path.V3.PhoneNumber { .init(contract: contract, phoneNumber: phoneNumber) }
}

extension Twilio.Routes.Path.V3.PhoneNumber {
    public func get() async throws(Twilio.Routes.Failure) -> Twilio.Routes.V3PhoneNumber { try await self.contract.v3.phoneNumbers.get(phoneNumber: self.phoneNumber) }

    public func update(voiceRegion: String? = nil, messagingRegion: String? = nil, friendlyName: String? = nil) async throws(Twilio.Routes.Failure) -> Twilio.Routes.V3PhoneNumber {
        try await self.contract.v3.phoneNumbers.update(
            phoneNumber: self.phoneNumber,
            TwilioRoutesContracts.API.V3.PhoneNumbers.Request.Update(voiceRegion: voiceRegion, messagingRegion: messagingRegion, friendlyName: friendlyName)
        )
    }
}
