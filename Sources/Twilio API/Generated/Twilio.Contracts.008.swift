public import Twilio
public import Twilio_API_Contracts_1
public import Twilio_API_Types

extension Twilio.Path.Account {
    public struct AuthorizedConnectApps: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
    }
}

extension Twilio.Path.Account {
    public var authorizedConnectApps: Twilio.Path.Account.AuthorizedConnectApps { .init(contract: contract, accountSid: accountSid) }
}

extension Twilio.Path.Account.AuthorizedConnectApps {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Failure) -> TwilioContracts1.Accounts.AuthorizedConnectApps.Reply.List {
        try await self.contract.accounts.authorizedConnectApps.list(
            accountSid: self.accountSid,
            TwilioContracts1.Accounts.AuthorizedConnectApps.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
