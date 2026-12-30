public import Twilio_API_IP_Messaging_Types

extension Twilio.IP.Messaging.Path.V1 {
    public struct Services: Sendable {
        package let contract: TwilioIPMessagingContracts.API
    }
}

extension Twilio.IP.Messaging.Path.V1 {
    public var services: Twilio.IP.Messaging.Path.V1.Services { .init(contract: contract) }
}

extension Twilio.IP.Messaging.Path.V1.Services {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.IP.Messaging.Failure) -> TwilioIPMessagingContracts.API.V1.Services.Reply.List {
        try await self.contract.v1.services.list(TwilioIPMessagingContracts.API.V1.Services.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(friendlyName: String) async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V1Service {
        try await self.contract.v1.services.create(TwilioIPMessagingContracts.API.V1.Services.Request.Create(friendlyName: friendlyName))
    }
}
