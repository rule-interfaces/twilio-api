public import Coder
public import IETF_RFC_3339
public import Twilio
public import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account.Usage {
    public struct Records: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
    }
}

extension Twilio.Path.Account.Usage {
    public var records: Twilio.Path.Account.Usage.Records { .init(contract: contract, accountSid: accountSid) }
}

extension Twilio.Path.Account.Usage.Records {
    public func list(
        category: String? = nil,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        includeSubaccounts: Bool? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Failure) -> TwilioContracts2.Accounts.Usage.Records.Reply.List {
        try await self.contract.accounts.usage.records.list(
            accountSid: self.accountSid,
            TwilioContracts2.Accounts.Usage.Records.Request.ListQuery(
                category: category,
                startDate: startDate,
                endDate: endDate,
                includeSubaccounts: includeSubaccounts,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        )
    }
}
