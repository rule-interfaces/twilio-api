public import Twilio_API_Voice_Types

extension Twilio.Voice.Path.V1.DialingPermissions {
    public struct Country: Sendable {
        package let contract: TwilioVoiceContracts.API
        package let isoCode: String
    }
}

extension Twilio.Voice.Path.V1.DialingPermissions {
    public func country(_ isoCode: String) -> Twilio.Voice.Path.V1.DialingPermissions.Country { .init(contract: contract, isoCode: isoCode) }
}

extension Twilio.Voice.Path.V1.DialingPermissions.Country {
    public func get() async throws(Twilio.Voice.Failure) -> Twilio.Voice.DialingPermissionsCountryInstance { try await self.contract.v1.dialingPermissions.countries.get(isoCode: self.isoCode) }
}
