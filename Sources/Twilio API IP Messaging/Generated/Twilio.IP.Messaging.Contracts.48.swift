public import Twilio_API_IP_Messaging_Types

extension Twilio.IP.Messaging.Path.V2.Service {
    public struct Bindings: Sendable {
        package let contract: TwilioIPMessagingContracts.API
        package let serviceSid: String
    }
}

extension Twilio.IP.Messaging.Path.V2.Service {
    public var bindings: Twilio.IP.Messaging.Path.V2.Service.Bindings { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.IP.Messaging.Path.V2.Service.Bindings {
    public func list(
        bindingType: [TwilioIPMessagingContracts.API.V2.Services.Bindings.Request.ListQuery.BindingType]? = nil,
        identity: [String]? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.IP.Messaging.Failure) -> TwilioIPMessagingContracts.API.V2.Services.Bindings.Reply.List {
        try await self.contract.v2.services.bindings.list(
            serviceSid: self.serviceSid,
            TwilioIPMessagingContracts.API.V2.Services.Bindings.Request.ListQuery(bindingType: bindingType, identity: identity, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
