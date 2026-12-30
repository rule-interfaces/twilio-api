public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V2.HostedNumber.AuthorizationDocument {
    public struct DependentHostedNumberOrders: Sendable {
        package let contract: TwilioNumbersContracts.API
        package let signingDocumentSid: String
    }
}

extension Twilio.Numbers.Path.V2.HostedNumber.AuthorizationDocument {
    public var dependentHostedNumberOrders: Twilio.Numbers.Path.V2.HostedNumber.AuthorizationDocument.DependentHostedNumberOrders { .init(contract: contract, signingDocumentSid: signingDocumentSid) }
}

extension Twilio.Numbers.Path.V2.HostedNumber.AuthorizationDocument.DependentHostedNumberOrders {
    public func list(
        status: TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.DependentHostedNumberOrders.Request.ListQuery.Status? = nil,
        phoneNumber: String? = nil,
        incomingPhoneNumberSid: String? = nil,
        friendlyName: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Numbers.Failure) -> TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.DependentHostedNumberOrders.Reply.List {
        try await self.contract.v2.hostedNumber.authorizationDocuments.dependentHostedNumberOrders.list(
            signingDocumentSid: self.signingDocumentSid,
            TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.DependentHostedNumberOrders.Request.ListQuery(
                status: status,
                phoneNumber: phoneNumber,
                incomingPhoneNumberSid: incomingPhoneNumberSid,
                friendlyName: friendlyName,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        )
    }
}
