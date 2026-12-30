public import Twilio
public import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account {
    public struct SigningKeys: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
    }
}

extension Twilio.Path.Account {
    public var signingKeys: Twilio.Path.Account.SigningKeys { .init(contract: contract, accountSid: accountSid) }
}

extension Twilio.Path.Account.SigningKeys {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Failure) -> TwilioContracts2.Accounts.SigningKeys.Reply.List {
        try await self.contract.accounts.signingKeys.list(accountSid: self.accountSid, TwilioContracts2.Accounts.SigningKeys.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(friendlyName: String? = nil) async throws(Twilio.Failure) -> Twilio.NewSigningKey {
        try await self.contract.accounts.signingKeys.create(accountSid: self.accountSid, TwilioContracts2.Accounts.SigningKeys.Request.Create(friendlyName: friendlyName))
    }
}
