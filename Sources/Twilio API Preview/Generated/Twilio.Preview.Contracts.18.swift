public import Twilio_API_Preview_Types

extension Twilio.Preview.Path.HostedNumbers {
    public struct AuthorizationDocuments: Sendable {
        package let contract: TwilioPreviewContracts.API
    }
}

extension Twilio.Preview.Path.HostedNumbers {
    public var authorizationDocuments: Twilio.Preview.Path.HostedNumbers.AuthorizationDocuments { .init(contract: contract) }
}

extension Twilio.Preview.Path.HostedNumbers.AuthorizationDocuments {
    public func list(
        email: String? = nil,
        status: TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.Request.ListQuery.Status? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Preview.Failure) -> TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.Reply.List {
        try await self.contract.hostedNumbers.authorizationDocuments.list(
            TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.Request.ListQuery(email: email, status: status, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        hostedNumberOrderSids: [String],
        addressSid: String,
        email: String,
        contactTitle: String,
        contactPhoneNumber: String,
        ccEmails: [String]? = nil
    ) async throws(Twilio.Preview.Failure) -> Twilio.Preview.HostedNumbersAuthorizationDocument {
        try await self.contract.hostedNumbers.authorizationDocuments.create(
            TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.Request.Create(
                hostedNumberOrderSids: hostedNumberOrderSids,
                addressSid: addressSid,
                email: email,
                contactTitle: contactTitle,
                contactPhoneNumber: contactPhoneNumber,
                ccEmails: ccEmails
            )
        )
    }
}
