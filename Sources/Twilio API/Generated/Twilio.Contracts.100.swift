public import Twilio
public import Twilio_API_Contracts_1
public import Twilio_API_Types

extension Twilio.Path.Account.IncomingPhoneNumber {
    public struct AssignedAddOns: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let resourceSid: String
    }
}

extension Twilio.Path.Account.IncomingPhoneNumber {
    public var assignedAddOns: Twilio.Path.Account.IncomingPhoneNumber.AssignedAddOns { .init(contract: contract, accountSid: accountSid, resourceSid: resourceSid) }
}

extension Twilio.Path.Account.IncomingPhoneNumber.AssignedAddOns {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Failure) -> TwilioContracts1.Accounts.IncomingPhoneNumbers.AssignedAddOns.Reply.List {
        try await self.contract.accounts.incomingPhoneNumbers.assignedAddOns.list(
            accountSid: self.accountSid,
            resourceSid: self.resourceSid,
            TwilioContracts1.Accounts.IncomingPhoneNumbers.AssignedAddOns.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(installedAddOnSid: String) async throws(Twilio.Failure) -> Twilio.IncomingPhoneNumberAssignedAddOn {
        try await self.contract.accounts.incomingPhoneNumbers.assignedAddOns.create(
            accountSid: self.accountSid,
            resourceSid: self.resourceSid,
            TwilioContracts1.Accounts.IncomingPhoneNumbers.AssignedAddOns.Request.Create(installedAddOnSid: installedAddOnSid)
        )
    }
}
