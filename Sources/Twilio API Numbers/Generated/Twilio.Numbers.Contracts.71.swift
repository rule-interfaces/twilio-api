public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V2.HostedNumber {
    public struct AuthorizationDocument: Sendable {
        package let contract: TwilioNumbersContracts.API
        package let signingDocumentSid: String
    }
}

extension Twilio.Numbers.Path.V2.HostedNumber {
    public func authorizationDocument(_ signingDocumentSid: String) -> Twilio.Numbers.Path.V2.HostedNumber.AuthorizationDocument { .init(contract: contract, signingDocumentSid: signingDocumentSid) }
}

extension Twilio.Numbers.Path.V2.HostedNumber.AuthorizationDocument {
    public func get() async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V2AuthorizationDocument {
        try await self.contract.v2.hostedNumber.authorizationDocuments.get(signingDocumentSid: self.signingDocumentSid)
    }

    public func delete() async throws(Twilio.Numbers.Failure) { try await self.contract.v2.hostedNumber.authorizationDocuments.delete(signingDocumentSid: self.signingDocumentSid) }
}
