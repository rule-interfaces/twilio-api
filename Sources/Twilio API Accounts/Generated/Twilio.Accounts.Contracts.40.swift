public import Twilio_API_Accounts_Types

extension Twilio.Accounts.Path.V1.Messaging {
    public struct SmsPumpingProtection: Sendable {
        package let contract: TwilioAccountsContracts.API
    }
}

extension Twilio.Accounts.Path.V1.Messaging {
    public var smsPumpingProtection: Twilio.Accounts.Path.V1.Messaging.SmsPumpingProtection { .init(contract: contract) }
}

extension Twilio.Accounts.Path.V1.Messaging.SmsPumpingProtection {
    public func get() async throws(Twilio.Accounts.Failure) -> Twilio.Accounts.MessagingSmsPumpingProtection { try await self.contract.v1.messaging.smsPumpingProtection.get() }

    public func update(
        protectionMode: String,
        defaultProtectionLevel: String? = nil,
        messageIntent: String? = nil,
        countrySpecificProtectionLevel: [String: String]? = nil
    ) async throws(Twilio.Accounts.Failure) -> Twilio.Accounts.MessagingSmsPumpingProtection {
        try await self.contract.v1.messaging.smsPumpingProtection.update(
            TwilioAccountsContracts.API.V1.Messaging.SmsPumpingProtection.Request.Update(
                protectionMode: protectionMode,
                defaultProtectionLevel: defaultProtectionLevel,
                messageIntent: messageIntent,
                countrySpecificProtectionLevel: countrySpecificProtectionLevel
            )
        )
    }
}
