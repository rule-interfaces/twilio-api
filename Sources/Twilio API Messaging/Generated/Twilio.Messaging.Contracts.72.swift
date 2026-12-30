public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V1.Service {
    public struct DestinationAlphaSenders: Sendable {
        package let contract: TwilioMessagingContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Messaging.Path.V1.Service {
    public var destinationAlphaSenders: Twilio.Messaging.Path.V1.Service.DestinationAlphaSenders { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.Messaging.Path.V1.Service.DestinationAlphaSenders {
    public func list(
        isoCountryCode: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Messaging.Failure) -> TwilioMessagingContracts.API.V1.Services.DestinationAlphaSenders.Reply.List {
        try await self.contract.v1.services.destinationAlphaSenders.list(
            serviceSid: self.serviceSid,
            TwilioMessagingContracts.API.V1.Services.DestinationAlphaSenders.Request.ListQuery(isoCountryCode: isoCountryCode, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(alphaSender: String, isoCountryCode: String? = nil) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1ServiceDestinationAlphaSender {
        try await self.contract.v1.services.destinationAlphaSenders.create(
            serviceSid: self.serviceSid,
            TwilioMessagingContracts.API.V1.Services.DestinationAlphaSenders.Request.Create(alphaSender: alphaSender, isoCountryCode: isoCountryCode)
        )
    }
}
