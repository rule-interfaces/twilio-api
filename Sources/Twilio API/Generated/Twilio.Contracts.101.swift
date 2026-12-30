public import Twilio
import Twilio_API_Contracts_1
public import Twilio_API_Types

extension Twilio.Path.Account.IncomingPhoneNumber {
    public struct AssignedAddOn: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let resourceSid: String
        package let assignedAddOnSid: String
    }
}

extension Twilio.Path.Account.IncomingPhoneNumber {
    public func assignedAddOn(_ assignedAddOnSid: String) -> Twilio.Path.Account.IncomingPhoneNumber.AssignedAddOn {
        .init(contract: contract, accountSid: accountSid, resourceSid: resourceSid, assignedAddOnSid: assignedAddOnSid)
    }
}

extension Twilio.Path.Account.IncomingPhoneNumber.AssignedAddOn {
    public func get() async throws(Twilio.Failure) -> Twilio.IncomingPhoneNumberAssignedAddOn {
        try await self.contract.accounts.incomingPhoneNumbers.assignedAddOns.get(accountSid: self.accountSid, resourceSid: self.resourceSid, assignedAddOnSid: self.assignedAddOnSid)
    }

    public func delete() async throws(Twilio.Failure) {
        try await self.contract.accounts.incomingPhoneNumbers.assignedAddOns.delete(accountSid: self.accountSid, resourceSid: self.resourceSid, assignedAddOnSid: self.assignedAddOnSid)
    }
}
