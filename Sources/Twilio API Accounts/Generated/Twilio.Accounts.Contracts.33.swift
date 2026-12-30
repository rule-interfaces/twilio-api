public import Twilio_API_Accounts_Types

extension Twilio.Accounts.Path.V1.Credentials {
    public struct AWS: Sendable {
        package let contract: TwilioAccountsContracts.API
    }
}

extension Twilio.Accounts.Path.V1.Credentials {
    public var aws: Twilio.Accounts.Path.V1.Credentials.AWS { .init(contract: contract) }
}

extension Twilio.Accounts.Path.V1.Credentials.AWS {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Accounts.Failure) -> TwilioAccountsContracts.API.V1.Credentials.AWS.Reply.List {
        try await self.contract.v1.credentials.aws.list(TwilioAccountsContracts.API.V1.Credentials.AWS.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(credentials: String, friendlyName: String? = nil, accountSid: String? = nil) async throws(Twilio.Accounts.Failure) -> Twilio.Accounts.CredentialAws {
        try await self.contract.v1.credentials.aws.create(TwilioAccountsContracts.API.V1.Credentials.AWS.Request.Create(credentials: credentials, friendlyName: friendlyName, accountSid: accountSid))
    }
}
