public import Twilio_API_Verify_Types

extension Twilio.Verify.Path.V2.Service {
    public struct Webhooks: Sendable {
        package let contract: TwilioVerifyContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Verify.Path.V2.Service {
    public var webhooks: Twilio.Verify.Path.V2.Service.Webhooks { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.Verify.Path.V2.Service.Webhooks {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Verify.Failure) -> TwilioVerifyContracts.API.V2.Services.Webhooks.Reply.List {
        try await self.contract.v2.services.webhooks.list(
            serviceSid: self.serviceSid,
            TwilioVerifyContracts.API.V2.Services.Webhooks.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        friendlyName: String,
        eventTypes: [String],
        webhookUrl: String,
        status: TwilioVerifyContracts.API.V2.Services.Webhooks.Request.Create.Status? = nil,
        version: TwilioVerifyContracts.API.V2.Services.Webhooks.Request.Create.Version? = nil
    ) async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceWebhook {
        try await self.contract.v2.services.webhooks.create(
            serviceSid: self.serviceSid,
            TwilioVerifyContracts.API.V2.Services.Webhooks.Request.Create(friendlyName: friendlyName, eventTypes: eventTypes, webhookUrl: webhookUrl, status: status, version: version)
        )
    }
}
