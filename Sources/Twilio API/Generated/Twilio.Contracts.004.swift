public import Twilio
public import Twilio_API_Types

extension Twilio.Path {
    public struct Accounts: Sendable {
        package let contract: TwilioContracts.API
    }
}

extension Twilio.Path {
    public var accounts: Twilio.Path.Accounts { .init(contract: contract) }
}

extension Twilio.Path.Accounts {
    public func list(
        friendlyName: String? = nil,
        status: TwilioContracts.API.Accounts.Request.ListQuery.Status? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Failure) -> TwilioContracts.API.Accounts.Reply.List {
        try await self.contract.accounts.list(TwilioContracts.API.Accounts.Request.ListQuery(friendlyName: friendlyName, status: status, pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(friendlyName: String? = nil) async throws(Twilio.Failure) -> Twilio.Account {
        try await self.contract.accounts.create(TwilioContracts.API.Accounts.Request.Create(friendlyName: friendlyName))
    }
}
