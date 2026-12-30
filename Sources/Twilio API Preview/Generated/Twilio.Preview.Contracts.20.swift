public import Twilio_API_Preview_Types

extension Twilio.Preview.Path.HostedNumbers {
    public struct AuthorizationDocument: Sendable {
        package let contract: TwilioPreviewContracts.API
        package let signingDocumentSid: String
    }
}

extension Twilio.Preview.Path.HostedNumbers {
    public func authorizationDocument(_ signingDocumentSid: String) -> Twilio.Preview.Path.HostedNumbers.AuthorizationDocument { .init(contract: contract, signingDocumentSid: signingDocumentSid) }
}

extension Twilio.Preview.Path.HostedNumbers.AuthorizationDocument {
    public func get() async throws(Twilio.Preview.Failure) -> Twilio.Preview.HostedNumbersAuthorizationDocument {
        try await self.contract.hostedNumbers.authorizationDocuments.get(signingDocumentSid: self.signingDocumentSid)
    }

    public func update(
        hostedNumberOrderSids: [String]? = nil,
        addressSid: String? = nil,
        email: String? = nil,
        ccEmails: [String]? = nil,
        status: TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.Request.Update.Status? = nil,
        contactTitle: String? = nil,
        contactPhoneNumber: String? = nil
    ) async throws(Twilio.Preview.Failure) -> Twilio.Preview.HostedNumbersAuthorizationDocument {
        try await self.contract.hostedNumbers.authorizationDocuments.update(
            signingDocumentSid: self.signingDocumentSid,
            TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.Request.Update(
                hostedNumberOrderSids: hostedNumberOrderSids,
                addressSid: addressSid,
                email: email,
                ccEmails: ccEmails,
                status: status,
                contactTitle: contactTitle,
                contactPhoneNumber: contactPhoneNumber
            )
        )
    }

    public func delete() async throws(Twilio.Preview.Failure) { try await self.contract.hostedNumbers.authorizationDocuments.delete(signingDocumentSid: self.signingDocumentSid) }
}
