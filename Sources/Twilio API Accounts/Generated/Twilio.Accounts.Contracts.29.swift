public import Twilio_API_Accounts_Types

extension Twilio.Accounts.Path.V1.Consents {
    public struct Bulk: Sendable {
        package let contract: TwilioAccountsContracts.API
    }
}

extension Twilio.Accounts.Path.V1.Consents {
    public var bulk: Twilio.Accounts.Path.V1.Consents.Bulk { .init(contract: contract) }
}

extension Twilio.Accounts.Path.V1.Consents.Bulk {
    public func create(items: [[String: String]]) async throws(Twilio.Accounts.Failure) -> Twilio.Accounts.BulkConsents {
        try await self.contract.v1.consents.bulk.create(TwilioAccountsContracts.API.V1.Consents.Bulk.Request.Create(items: items))
    }
}
