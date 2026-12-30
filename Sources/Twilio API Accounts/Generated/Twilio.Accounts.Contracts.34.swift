public import Twilio_API_Accounts_Types

extension Twilio.Accounts.Path.V1.Credentials {
    public struct PublicKeys: Sendable {
        package let contract: TwilioAccountsContracts.API
    }
}

extension Twilio.Accounts.Path.V1.Credentials {
    public var publicKeys: Twilio.Accounts.Path.V1.Credentials.PublicKeys { .init(contract: contract) }
}

extension Twilio.Accounts.Path.V1.Credentials.PublicKeys {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Accounts.Failure) -> TwilioAccountsContracts.API.V1.Credentials.PublicKeys.Reply.List {
        try await self.contract.v1.credentials.publicKeys.list(TwilioAccountsContracts.API.V1.Credentials.PublicKeys.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(publicKey: String, friendlyName: String? = nil, accountSid: String? = nil) async throws(Twilio.Accounts.Failure) -> Twilio.Accounts.CredentialPublicKey {
        try await self.contract.v1.credentials.publicKeys.create(
            TwilioAccountsContracts.API.V1.Credentials.PublicKeys.Request.Create(publicKey: publicKey, friendlyName: friendlyName, accountSid: accountSid)
        )
    }
}
