public import Twilio_API_Accounts_Types

extension Twilio.Accounts.Path.V1.Messaging.GeoPermissions {
    public struct Inheritance: Sendable {
        package let contract: TwilioAccountsContracts.API
    }
}

extension Twilio.Accounts.Path.V1.Messaging.GeoPermissions {
    public var inheritance: Twilio.Accounts.Path.V1.Messaging.GeoPermissions.Inheritance { .init(contract: contract) }
}

extension Twilio.Accounts.Path.V1.Messaging.GeoPermissions.Inheritance {
    public func get() async throws(Twilio.Accounts.Failure) -> Twilio.Accounts.MessagingGeopermissionsInheritance { try await self.contract.v1.messaging.geoPermissions.inheritance.get() }

    public func update(inheritance: Bool) async throws(Twilio.Accounts.Failure) -> Twilio.Accounts.MessagingGeopermissionsInheritance {
        try await self.contract.v1.messaging.geoPermissions.inheritance.update(TwilioAccountsContracts.API.V1.Messaging.GeoPermissions.Inheritance.Request.Update(inheritance: inheritance))
    }
}
