public import Twilio_API_Preview_Types

extension Twilio.Preview.Path.HostedNumbers.AuthorizationDocument {
    public struct DependentHostedNumberOrders: Sendable {
        package let contract: TwilioPreviewContracts.API
        package let signingDocumentSid: String
    }
}

extension Twilio.Preview.Path.HostedNumbers.AuthorizationDocument {
    public var dependentHostedNumberOrders: Twilio.Preview.Path.HostedNumbers.AuthorizationDocument.DependentHostedNumberOrders { .init(contract: contract, signingDocumentSid: signingDocumentSid) }
}

extension Twilio.Preview.Path.HostedNumbers.AuthorizationDocument.DependentHostedNumberOrders {
    public func list(
        status: TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.DependentHostedNumberOrders.Request.ListQuery.Status? = nil,
        phoneNumber: String? = nil,
        incomingPhoneNumberSid: String? = nil,
        friendlyName: String? = nil,
        uniqueName: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Preview.Failure) -> TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.DependentHostedNumberOrders.Reply.List {
        try await self.contract.hostedNumbers.authorizationDocuments.dependentHostedNumberOrders.list(
            signingDocumentSid: self.signingDocumentSid,
            TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.DependentHostedNumberOrders.Request.ListQuery(
                status: status,
                phoneNumber: phoneNumber,
                incomingPhoneNumberSid: incomingPhoneNumberSid,
                friendlyName: friendlyName,
                uniqueName: uniqueName,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        )
    }
}
