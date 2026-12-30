public import Twilio_API_Routes_Types

extension Twilio.Routes.Path.V2 {
    public struct PhoneNumber: Sendable {
        package let contract: TwilioRoutesContracts.API
        package let phoneNumber: String
    }
}

extension Twilio.Routes.Path.V2 {
    public func phoneNumber(_ phoneNumber: String) -> Twilio.Routes.Path.V2.PhoneNumber { .init(contract: contract, phoneNumber: phoneNumber) }
}

extension Twilio.Routes.Path.V2.PhoneNumber {
    public func get() async throws(Twilio.Routes.Failure) -> Twilio.Routes.V2PhoneNumber { try await self.contract.v2.phoneNumbers.get(phoneNumber: self.phoneNumber) }

    public func update(voiceRegion: String? = nil, friendlyName: String? = nil) async throws(Twilio.Routes.Failure) -> Twilio.Routes.V2PhoneNumber {
        try await self.contract.v2.phoneNumbers.update(phoneNumber: self.phoneNumber, TwilioRoutesContracts.API.V2.PhoneNumbers.Request.Update(voiceRegion: voiceRegion, friendlyName: friendlyName))
    }
}
