public import Twilio_API_Voice_Types

extension Twilio.Voice.Path.V1 {
    public struct ConnectionPolicies: Sendable {
        package let contract: TwilioVoiceContracts.API
    }
}

extension Twilio.Voice.Path.V1 {
    public var connectionPolicies: Twilio.Voice.Path.V1.ConnectionPolicies { .init(contract: contract) }
}

extension Twilio.Voice.Path.V1.ConnectionPolicies {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Voice.Failure) -> TwilioVoiceContracts.API.V1.ConnectionPolicies.Reply.List {
        try await self.contract.v1.connectionPolicies.list(TwilioVoiceContracts.API.V1.ConnectionPolicies.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(friendlyName: String? = nil) async throws(Twilio.Voice.Failure) -> Twilio.Voice.ConnectionPolicy {
        try await self.contract.v1.connectionPolicies.create(TwilioVoiceContracts.API.V1.ConnectionPolicies.Request.Create(friendlyName: friendlyName))
    }
}
