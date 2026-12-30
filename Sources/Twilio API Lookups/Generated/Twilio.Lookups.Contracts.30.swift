public import Twilio_API_Lookups_Types

extension Twilio.Lookups.Path.V2.PhoneNumber {
    public struct Override: Sendable {
        package let contract: TwilioLookupsContracts.API
        package let phoneNumber: String
        package let field: String
    }
}

extension Twilio.Lookups.Path.V2.PhoneNumber {
    public func override(_ field: String) -> Twilio.Lookups.Path.V2.PhoneNumber.Override { .init(contract: contract, phoneNumber: phoneNumber, field: field) }
}

extension Twilio.Lookups.Path.V2.PhoneNumber.Override {
    public func get() async throws(Twilio.Lookups.Failure) -> Twilio.Lookups.OverridesResponse {
        try await self.contract.v2.phoneNumbers.overrides.get(phoneNumber: self.phoneNumber, field: self.field)
    }

    public func create(
        lineType: TwilioLookupsContracts.API.V2.PhoneNumbers.Overrides.Request.Create.LineType? = nil,
        reason: String? = nil
    ) async throws(Twilio.Lookups.Failure) -> Twilio.Lookups.OverridesResponse {
        try await self.contract.v2.phoneNumbers.overrides.create(
            phoneNumber: self.phoneNumber,
            field: self.field,
            TwilioLookupsContracts.API.V2.PhoneNumbers.Overrides.Request.Create(lineType: lineType, reason: reason)
        )
    }

    public func update(
        lineType: TwilioLookupsContracts.API.V2.PhoneNumbers.Overrides.Request.Update.LineType? = nil,
        reason: String? = nil
    ) async throws(Twilio.Lookups.Failure) -> Twilio.Lookups.OverridesResponse {
        try await self.contract.v2.phoneNumbers.overrides.update(
            phoneNumber: self.phoneNumber,
            field: self.field,
            TwilioLookupsContracts.API.V2.PhoneNumbers.Overrides.Request.Update(lineType: lineType, reason: reason)
        )
    }

    public func delete() async throws(Twilio.Lookups.Failure) { try await self.contract.v2.phoneNumbers.overrides.delete(phoneNumber: self.phoneNumber, field: self.field) }
}
