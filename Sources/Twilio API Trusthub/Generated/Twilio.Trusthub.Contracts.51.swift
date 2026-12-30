public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1 {
    public struct SupportingDocuments: Sendable {
        package let contract: TwilioTrusthubContracts.API
    }
}

extension Twilio.Trusthub.Path.V1 {
    public var supportingDocuments: Twilio.Trusthub.Path.V1.SupportingDocuments { .init(contract: contract) }
}

extension Twilio.Trusthub.Path.V1.SupportingDocuments {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Trusthub.Failure) -> TwilioTrusthubContracts.API.V1.SupportingDocuments.Reply.List {
        try await self.contract.v1.supportingDocuments.list(TwilioTrusthubContracts.API.V1.SupportingDocuments.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(friendlyName: String, type: String, attributes: [String: String]? = nil) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.SupportingDocument {
        try await self.contract.v1.supportingDocuments.create(TwilioTrusthubContracts.API.V1.SupportingDocuments.Request.Create(friendlyName: friendlyName, type: type, attributes: attributes))
    }
}
