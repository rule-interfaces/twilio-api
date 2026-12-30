public import Twilio
import Twilio_API_Contracts_1
public import Twilio_API_Types

extension Twilio.Path.Account.IncomingPhoneNumber.AssignedAddOn {
    public struct Extension: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let resourceSid: String
        package let assignedAddOnSid: String
        package let sid: String
    }
}

extension Twilio.Path.Account.IncomingPhoneNumber.AssignedAddOn {
    public func `extension`(_ sid: String) -> Twilio.Path.Account.IncomingPhoneNumber.AssignedAddOn.Extension {
        .init(contract: contract, accountSid: accountSid, resourceSid: resourceSid, assignedAddOnSid: assignedAddOnSid, sid: sid)
    }
}

extension Twilio.Path.Account.IncomingPhoneNumber.AssignedAddOn.Extension {
    public func get() async throws(Twilio.Failure) -> Twilio.IncomingPhoneNumberAssignedAddOnExtension {
        try await self.contract.accounts.incomingPhoneNumbers.assignedAddOns.extensions.get(
            accountSid: self.accountSid,
            resourceSid: self.resourceSid,
            assignedAddOnSid: self.assignedAddOnSid,
            sid: self.sid
        )
    }
}
