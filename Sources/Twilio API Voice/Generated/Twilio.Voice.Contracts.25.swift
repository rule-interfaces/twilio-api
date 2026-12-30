public import Twilio_API_Voice_Types

extension Twilio.Voice.Path.V1 {
    public struct Settings: Sendable {
        package let contract: TwilioVoiceContracts.API
    }
}

extension Twilio.Voice.Path.V1 {
    public var settings: Twilio.Voice.Path.V1.Settings { .init(contract: contract) }
}

extension Twilio.Voice.Path.V1.Settings {
    public func get() async throws(Twilio.Voice.Failure) -> Twilio.Voice.DialingPermissionsSettings { try await self.contract.v1.settings.get() }

    public func update(dialingPermissionsInheritance: Bool? = nil) async throws(Twilio.Voice.Failure) -> Twilio.Voice.DialingPermissionsSettings {
        try await self.contract.v1.settings.update(TwilioVoiceContracts.API.V1.Settings.Request.Update(dialingPermissionsInheritance: dialingPermissionsInheritance))
    }
}
