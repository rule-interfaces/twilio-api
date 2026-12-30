public import Coder
public import IETF_RFC_3986
public import Twilio_API_Sync_Types

extension Twilio.Sync.Path.V1 {
    public struct Service: Sendable {
        package let contract: TwilioSyncContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Sync.Path.V1 {
    public func service(_ serviceSid: String) -> Twilio.Sync.Path.V1.Service { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.Sync.Path.V1.Service {
    public func get() async throws(Twilio.Sync.Failure) -> Twilio.Sync.Service { try await self.contract.v1.services.get(serviceSid: self.serviceSid) }

    public func update(
        webhookUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        friendlyName: String? = nil,
        reachabilityWebhooksEnabled: Bool? = nil,
        aclEnabled: Bool? = nil,
        reachabilityDebouncingEnabled: Bool? = nil,
        reachabilityDebouncingWindow: Int64? = nil,
        webhooksFromRestEnabled: Bool? = nil
    ) async throws(Twilio.Sync.Failure) -> Twilio.Sync.Service {
        try await self.contract.v1.services.update(
            serviceSid: self.serviceSid,
            TwilioSyncContracts.API.V1.Services.Request.Update(
                webhookUrl: webhookUrl,
                friendlyName: friendlyName,
                reachabilityWebhooksEnabled: reachabilityWebhooksEnabled,
                aclEnabled: aclEnabled,
                reachabilityDebouncingEnabled: reachabilityDebouncingEnabled,
                reachabilityDebouncingWindow: reachabilityDebouncingWindow,
                webhooksFromRestEnabled: webhooksFromRestEnabled
            )
        )
    }

    public func delete() async throws(Twilio.Sync.Failure) { try await self.contract.v1.services.delete(serviceSid: self.serviceSid) }
}
