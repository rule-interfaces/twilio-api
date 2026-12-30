public import Twilio
public import Twilio_API_Types

extension Twilio.Path {
    public struct Account: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
    }
}

extension Twilio.Path {
    public func account(_ accountSid: String) -> Twilio.Path.Account { .init(contract: contract, accountSid: accountSid) }
}

extension Twilio.Path.Account {
    public func createToken(ttl: Int64? = nil) async throws(Twilio.Failure) -> Twilio.Token {
        try await self.contract.accounts.createToken(accountSid: self.accountSid, TwilioContracts.API.Accounts.Request.CreateToken(ttl: ttl))
    }

    public func get() async throws(Twilio.Failure) -> Twilio.Account { try await self.contract.accounts.get(accountSid: self.accountSid) }

    public func update(friendlyName: String? = nil, status: TwilioContracts.API.Accounts.Request.Update.Status? = nil) async throws(Twilio.Failure) -> Twilio.Account {
        try await self.contract.accounts.update(accountSid: self.accountSid, TwilioContracts.API.Accounts.Request.Update(friendlyName: friendlyName, status: status))
    }
}
