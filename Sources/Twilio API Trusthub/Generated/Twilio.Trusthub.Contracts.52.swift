public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1 {
    public struct SupportingDocumentTypes: Sendable {
        package let contract: TwilioTrusthubContracts.API
    }
}

extension Twilio.Trusthub.Path.V1 {
    public var supportingDocumentTypes: Twilio.Trusthub.Path.V1.SupportingDocumentTypes { .init(contract: contract) }
}

extension Twilio.Trusthub.Path.V1.SupportingDocumentTypes {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Trusthub.Failure) -> TwilioTrusthubContracts.API.V1.SupportingDocumentTypes.Reply.List {
        try await self.contract.v1.supportingDocumentTypes.list(TwilioTrusthubContracts.API.V1.SupportingDocumentTypes.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }
}
