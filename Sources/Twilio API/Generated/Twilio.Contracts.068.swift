public import Twilio
import Twilio_API_Contracts_1
public import Twilio_API_Types

extension Twilio.Path.Account {
    public struct AuthorizedConnectApp: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let connectAppSid: String
    }
}

extension Twilio.Path.Account {
    public func authorizedConnectApp(_ connectAppSid: String) -> Twilio.Path.Account.AuthorizedConnectApp { .init(contract: contract, accountSid: accountSid, connectAppSid: connectAppSid) }
}

extension Twilio.Path.Account.AuthorizedConnectApp {
    public func get() async throws(Twilio.Failure) -> Twilio.AuthorizedConnectApp {
        try await self.contract.accounts.authorizedConnectApps.get(accountSid: self.accountSid, connectAppSid: self.connectAppSid)
    }
}
