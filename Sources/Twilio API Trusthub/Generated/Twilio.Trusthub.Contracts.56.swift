public import Coder
public import IETF_RFC_3986
public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1 {
    public struct CustomerProfile: Sendable {
        package let contract: TwilioTrusthubContracts.API
        package let customerProfileSid: String
    }
}

extension Twilio.Trusthub.Path.V1 {
    public func customerProfile(_ customerProfileSid: String) -> Twilio.Trusthub.Path.V1.CustomerProfile { .init(contract: contract, customerProfileSid: customerProfileSid) }
}

extension Twilio.Trusthub.Path.V1.CustomerProfile {
    public func get() async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.CustomerProfile { try await self.contract.v1.customerProfiles.get(customerProfileSid: self.customerProfileSid) }

    public func update(
        status: TwilioTrusthubContracts.API.V1.CustomerProfiles.Request.Update.Status? = nil,
        statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        friendlyName: String? = nil,
        email: String? = nil
    ) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.CustomerProfile {
        try await self.contract.v1.customerProfiles.update(
            customerProfileSid: self.customerProfileSid,
            TwilioTrusthubContracts.API.V1.CustomerProfiles.Request.Update(status: status, statusCallback: statusCallback, friendlyName: friendlyName, email: email)
        )
    }

    public func delete() async throws(Twilio.Trusthub.Failure) { try await self.contract.v1.customerProfiles.delete(customerProfileSid: self.customerProfileSid) }
}
