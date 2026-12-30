public import Twilio_API_Accounts_Types

extension Twilio.Accounts.Path.V1.Messaging {
    public struct GeoPermissions: Sendable {
        package let contract: TwilioAccountsContracts.API
    }
}

extension Twilio.Accounts.Path.V1.Messaging {
    public var geoPermissions: Twilio.Accounts.Path.V1.Messaging.GeoPermissions { .init(contract: contract) }
}

extension Twilio.Accounts.Path.V1.Messaging.GeoPermissions {
    public func get(countryCode: String? = nil) async throws(Twilio.Accounts.Failure) -> Twilio.Accounts.MessagingGeopermissions {
        try await self.contract.v1.messaging.geoPermissions.get(TwilioAccountsContracts.API.V1.Messaging.GeoPermissions.Request.GetQuery(countryCode: countryCode))
    }

    public func update(permissions: [[String: String]]) async throws(Twilio.Accounts.Failure) -> Twilio.Accounts.MessagingGeopermissions {
        try await self.contract.v1.messaging.geoPermissions.update(TwilioAccountsContracts.API.V1.Messaging.GeoPermissions.Request.Update(permissions: permissions))
    }
}
