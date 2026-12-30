public import Twilio_API_Accounts_Types

extension Twilio.Accounts.Path.V1.Contacts {
    public struct Bulk: Sendable {
        package let contract: TwilioAccountsContracts.API
    }
}

extension Twilio.Accounts.Path.V1.Contacts {
    public var bulk: Twilio.Accounts.Path.V1.Contacts.Bulk { .init(contract: contract) }
}

extension Twilio.Accounts.Path.V1.Contacts.Bulk {
    public func create(items: [[String: String]]) async throws(Twilio.Accounts.Failure) -> Twilio.Accounts.BulkContacts {
        try await self.contract.v1.contacts.bulk.create(TwilioAccountsContracts.API.V1.Contacts.Bulk.Request.Create(items: items))
    }
}
