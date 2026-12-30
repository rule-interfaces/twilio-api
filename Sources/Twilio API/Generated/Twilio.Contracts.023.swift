public import Coder
public import IETF_RFC_3986
public import Twilio
public import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account {
    public struct OutgoingCallerIds: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
    }
}

extension Twilio.Path.Account {
    public var outgoingCallerIds: Twilio.Path.Account.OutgoingCallerIds { .init(contract: contract, accountSid: accountSid) }
}

extension Twilio.Path.Account.OutgoingCallerIds {
    public func list(
        phoneNumber: String? = nil,
        friendlyName: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Failure) -> TwilioContracts2.Accounts.OutgoingCallerIds.Reply.List {
        try await self.contract.accounts.outgoingCallerIds.list(
            accountSid: self.accountSid,
            TwilioContracts2.Accounts.OutgoingCallerIds.Request.ListQuery(phoneNumber: phoneNumber, friendlyName: friendlyName, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        phoneNumber: String,
        friendlyName: String? = nil,
        callDelay: Int64? = nil,
        extension: String? = nil,
        statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        statusCallbackMethod: TwilioContracts2.Accounts.OutgoingCallerIds.Request.Create.StatusCallbackMethod? = nil
    ) async throws(Twilio.Failure) -> Twilio.ValidationRequest {
        try await self.contract.accounts.outgoingCallerIds.create(
            accountSid: self.accountSid,
            TwilioContracts2.Accounts.OutgoingCallerIds.Request.Create(
                phoneNumber: phoneNumber,
                friendlyName: friendlyName,
                callDelay: callDelay,
                extension: `extension`,
                statusCallback: statusCallback,
                statusCallbackMethod: statusCallbackMethod
            )
        )
    }
}
