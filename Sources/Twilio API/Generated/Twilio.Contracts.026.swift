public import Twilio
public import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account.SMS {
    public struct ShortCodes: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
    }
}

extension Twilio.Path.Account.SMS {
    public var shortCodes: Twilio.Path.Account.SMS.ShortCodes { .init(contract: contract, accountSid: accountSid) }
}

extension Twilio.Path.Account.SMS.ShortCodes {
    public func list(
        friendlyName: String? = nil,
        shortCode: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Failure) -> TwilioContracts2.Accounts.SMS.ShortCodes.Reply.List {
        try await self.contract.accounts.sms.shortCodes.list(
            accountSid: self.accountSid,
            TwilioContracts2.Accounts.SMS.ShortCodes.Request.ListQuery(friendlyName: friendlyName, shortCode: shortCode, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
