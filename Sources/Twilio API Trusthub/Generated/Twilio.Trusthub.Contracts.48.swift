public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1 {
    public struct EndUsers: Sendable {
        package let contract: TwilioTrusthubContracts.API
    }
}

extension Twilio.Trusthub.Path.V1 {
    public var endUsers: Twilio.Trusthub.Path.V1.EndUsers { .init(contract: contract) }
}

extension Twilio.Trusthub.Path.V1.EndUsers {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Trusthub.Failure) -> TwilioTrusthubContracts.API.V1.EndUsers.Reply.List {
        try await self.contract.v1.endUsers.list(TwilioTrusthubContracts.API.V1.EndUsers.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(friendlyName: String, type: String, attributes: [String: String]? = nil) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.EndUser {
        try await self.contract.v1.endUsers.create(TwilioTrusthubContracts.API.V1.EndUsers.Request.Create(friendlyName: friendlyName, type: type, attributes: attributes))
    }
}
