public import Twilio_API_Verify_Types

extension Twilio.Verify.Path.V2.Service {
    public struct Webhook: Sendable {
        package let contract: TwilioVerifyContracts.API
        package let serviceSid: String
        package let sid: String
    }
}

extension Twilio.Verify.Path.V2.Service {
    public func webhook(_ sid: String) -> Twilio.Verify.Path.V2.Service.Webhook { .init(contract: contract, serviceSid: serviceSid, sid: sid) }
}

extension Twilio.Verify.Path.V2.Service.Webhook {
    public func get() async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceWebhook { try await self.contract.v2.services.webhooks.get(serviceSid: self.serviceSid, sid: self.sid) }

    public func update(
        friendlyName: String? = nil,
        eventTypes: [String]? = nil,
        webhookUrl: String? = nil,
        status: TwilioVerifyContracts.API.V2.Services.Webhooks.Request.Update.Status? = nil,
        version: TwilioVerifyContracts.API.V2.Services.Webhooks.Request.Update.Version? = nil
    ) async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceWebhook {
        try await self.contract.v2.services.webhooks.update(
            serviceSid: self.serviceSid,
            sid: self.sid,
            TwilioVerifyContracts.API.V2.Services.Webhooks.Request.Update(friendlyName: friendlyName, eventTypes: eventTypes, webhookUrl: webhookUrl, status: status, version: version)
        )
    }

    public func delete() async throws(Twilio.Verify.Failure) { try await self.contract.v2.services.webhooks.delete(serviceSid: self.serviceSid, sid: self.sid) }
}
