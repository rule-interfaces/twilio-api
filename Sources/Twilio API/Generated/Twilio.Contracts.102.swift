public import Twilio
public import Twilio_API_Contracts_1
public import Twilio_API_Types

extension Twilio.Path.Account.IncomingPhoneNumber.AssignedAddOn {
    public struct Extensions: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let resourceSid: String
        package let assignedAddOnSid: String
    }
}

extension Twilio.Path.Account.IncomingPhoneNumber.AssignedAddOn {
    public var extensions: Twilio.Path.Account.IncomingPhoneNumber.AssignedAddOn.Extensions {
        .init(contract: contract, accountSid: accountSid, resourceSid: resourceSid, assignedAddOnSid: assignedAddOnSid)
    }
}

extension Twilio.Path.Account.IncomingPhoneNumber.AssignedAddOn.Extensions {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Failure) -> TwilioContracts1.Accounts.IncomingPhoneNumbers.AssignedAddOns.Extensions.Reply.List {
        try await self.contract.accounts.incomingPhoneNumbers.assignedAddOns.extensions.list(
            accountSid: self.accountSid,
            resourceSid: self.resourceSid,
            assignedAddOnSid: self.assignedAddOnSid,
            TwilioContracts1.Accounts.IncomingPhoneNumbers.AssignedAddOns.Extensions.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
