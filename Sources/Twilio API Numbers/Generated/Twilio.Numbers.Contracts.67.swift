public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V2.HostedNumber {
    public struct AuthorizationDocuments: Sendable {
        package let contract: TwilioNumbersContracts.API
    }
}

extension Twilio.Numbers.Path.V2.HostedNumber {
    public var authorizationDocuments: Twilio.Numbers.Path.V2.HostedNumber.AuthorizationDocuments { .init(contract: contract) }
}

extension Twilio.Numbers.Path.V2.HostedNumber.AuthorizationDocuments {
    public func list(
        email: String? = nil,
        status: TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.Request.ListQuery.Status? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Numbers.Failure) -> TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.Reply.List {
        try await self.contract.v2.hostedNumber.authorizationDocuments.list(
            TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.Request.ListQuery(email: email, status: status, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        addressSid: String,
        email: String,
        contactPhoneNumber: String,
        hostedNumberOrderSids: [String],
        contactTitle: String? = nil,
        ccEmails: [String]? = nil
    ) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V2AuthorizationDocument {
        try await self.contract.v2.hostedNumber.authorizationDocuments.create(
            TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.Request.Create(
                addressSid: addressSid,
                email: email,
                contactPhoneNumber: contactPhoneNumber,
                hostedNumberOrderSids: hostedNumberOrderSids,
                contactTitle: contactTitle,
                ccEmails: ccEmails
            )
        )
    }
}
