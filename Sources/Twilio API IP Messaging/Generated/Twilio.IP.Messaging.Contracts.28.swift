public import Twilio_API_IP_Messaging_Types

extension Twilio.IP.Messaging.Path.V1 {
    public struct Credentials: Sendable {
        package let contract: TwilioIPMessagingContracts.API
    }
}

extension Twilio.IP.Messaging.Path.V1 {
    public var credentials: Twilio.IP.Messaging.Path.V1.Credentials { .init(contract: contract) }
}

extension Twilio.IP.Messaging.Path.V1.Credentials {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.IP.Messaging.Failure) -> TwilioIPMessagingContracts.API.V1.Credentials.Reply.List {
        try await self.contract.v1.credentials.list(TwilioIPMessagingContracts.API.V1.Credentials.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(
        type: TwilioIPMessagingContracts.API.V1.Credentials.Request.Create.TypeValue,
        friendlyName: String? = nil,
        certificate: String? = nil,
        privateKey: String? = nil,
        sandbox: Bool? = nil,
        apiKey: String? = nil,
        secret: String? = nil
    ) async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V1Credential {
        try await self.contract.v1.credentials.create(
            TwilioIPMessagingContracts.API.V1.Credentials.Request.Create(
                type: type,
                friendlyName: friendlyName,
                certificate: certificate,
                privateKey: privateKey,
                sandbox: sandbox,
                apiKey: apiKey,
                secret: secret
            )
        )
    }
}
