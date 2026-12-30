public import Twilio
public import Twilio_API_Contracts_1
public import Twilio_API_Types

extension Twilio.Path.Account {
    public struct ConnectApps: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
    }
}

extension Twilio.Path.Account {
    public var connectApps: Twilio.Path.Account.ConnectApps { .init(contract: contract, accountSid: accountSid) }
}

extension Twilio.Path.Account.ConnectApps {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Failure) -> TwilioContracts1.Accounts.ConnectApps.Reply.List {
        try await self.contract.accounts.connectApps.list(accountSid: self.accountSid, TwilioContracts1.Accounts.ConnectApps.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }
}
