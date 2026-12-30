public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1 {
    public struct Policies: Sendable {
        package let contract: TwilioTrusthubContracts.API
    }
}

extension Twilio.Trusthub.Path.V1 {
    public var policies: Twilio.Trusthub.Path.V1.Policies { .init(contract: contract) }
}

extension Twilio.Trusthub.Path.V1.Policies {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Trusthub.Failure) -> TwilioTrusthubContracts.API.V1.Policies.Reply.List {
        try await self.contract.v1.policies.list(TwilioTrusthubContracts.API.V1.Policies.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }
}
