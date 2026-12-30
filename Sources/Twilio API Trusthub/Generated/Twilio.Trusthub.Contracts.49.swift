public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1 {
    public struct EndUserTypes: Sendable {
        package let contract: TwilioTrusthubContracts.API
    }
}

extension Twilio.Trusthub.Path.V1 {
    public var endUserTypes: Twilio.Trusthub.Path.V1.EndUserTypes { .init(contract: contract) }
}

extension Twilio.Trusthub.Path.V1.EndUserTypes {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Trusthub.Failure) -> TwilioTrusthubContracts.API.V1.EndUserTypes.Reply.List {
        try await self.contract.v1.endUserTypes.list(TwilioTrusthubContracts.API.V1.EndUserTypes.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }
}
