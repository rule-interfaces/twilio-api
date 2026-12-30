public import Twilio_API_Accounts_Types

extension Twilio.Accounts.Path.V1.ComplianceSignals {
    public struct Check: Sendable {
        package let contract: TwilioAccountsContracts.API
    }
}

extension Twilio.Accounts.Path.V1.ComplianceSignals {
    public var check: Twilio.Accounts.Path.V1.ComplianceSignals.Check { .init(contract: contract) }
}

extension Twilio.Accounts.Path.V1.ComplianceSignals.Check {
    public func create(
        signals: [String],
        to: String,
        countryIsoCode: String,
        body: String? = nil,
        useCase: String? = nil,
        channel: String? = nil,
        zipCode: String? = nil,
        sendAt: String? = nil
    ) async throws(Twilio.Accounts.Failure) -> Twilio.Accounts.ComplianceSignalsCheck {
        try await self.contract.v1.complianceSignals.check.create(
            TwilioAccountsContracts.API.V1.ComplianceSignals.Check.Request.Create(
                signals: signals,
                to: to,
                countryIsoCode: countryIsoCode,
                body: body,
                useCase: useCase,
                channel: channel,
                zipCode: zipCode,
                sendAt: sendAt
            )
        )
    }
}
