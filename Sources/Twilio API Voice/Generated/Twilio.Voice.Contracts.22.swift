public import Twilio_API_Voice_Types

extension Twilio.Voice.Path.V1.DialingPermissions {
    public struct BulkCountryUpdates: Sendable {
        package let contract: TwilioVoiceContracts.API
    }
}

extension Twilio.Voice.Path.V1.DialingPermissions {
    public var bulkCountryUpdates: Twilio.Voice.Path.V1.DialingPermissions.BulkCountryUpdates { .init(contract: contract) }
}

extension Twilio.Voice.Path.V1.DialingPermissions.BulkCountryUpdates {
    public func create(updateRequest: String) async throws(Twilio.Voice.Failure) -> Twilio.Voice.DialingPermissionsCountryBulkUpdate {
        try await self.contract.v1.dialingPermissions.bulkCountryUpdates.create(TwilioVoiceContracts.API.V1.DialingPermissions.BulkCountryUpdates.Request.Create(updateRequest: updateRequest))
    }
}
