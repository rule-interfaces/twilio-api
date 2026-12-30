public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V1.Service {
    public struct AlphaSenders: Sendable {
        package let contract: TwilioMessagingContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Messaging.Path.V1.Service {
    public var alphaSenders: Twilio.Messaging.Path.V1.Service.AlphaSenders { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.Messaging.Path.V1.Service.AlphaSenders {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Messaging.Failure) -> TwilioMessagingContracts.API.V1.Services.AlphaSenders.Reply.List {
        try await self.contract.v1.services.alphaSenders.list(
            serviceSid: self.serviceSid,
            TwilioMessagingContracts.API.V1.Services.AlphaSenders.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(alphaSender: String) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1ServiceAlphaSender {
        try await self.contract.v1.services.alphaSenders.create(serviceSid: self.serviceSid, TwilioMessagingContracts.API.V1.Services.AlphaSenders.Request.Create(alphaSender: alphaSender))
    }
}
