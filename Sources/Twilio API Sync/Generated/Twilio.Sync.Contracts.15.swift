public import Coder
public import IETF_RFC_3986
public import Twilio_API_Sync_Types

extension Twilio.Sync.Path.V1 {
    public struct Services: Sendable {
        package let contract: TwilioSyncContracts.API
    }
}

extension Twilio.Sync.Path.V1 {
    public var services: Twilio.Sync.Path.V1.Services { .init(contract: contract) }
}

extension Twilio.Sync.Path.V1.Services {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Sync.Failure) -> TwilioSyncContracts.API.V1.Services.Reply.List {
        try await self.contract.v1.services.list(TwilioSyncContracts.API.V1.Services.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(
        friendlyName: String? = nil,
        webhookUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        reachabilityWebhooksEnabled: Bool? = nil,
        aclEnabled: Bool? = nil,
        reachabilityDebouncingEnabled: Bool? = nil,
        reachabilityDebouncingWindow: Int64? = nil,
        webhooksFromRestEnabled: Bool? = nil
    ) async throws(Twilio.Sync.Failure) -> Twilio.Sync.Service {
        try await self.contract.v1.services.create(
            TwilioSyncContracts.API.V1.Services.Request.Create(
                friendlyName: friendlyName,
                webhookUrl: webhookUrl,
                reachabilityWebhooksEnabled: reachabilityWebhooksEnabled,
                aclEnabled: aclEnabled,
                reachabilityDebouncingEnabled: reachabilityDebouncingEnabled,
                reachabilityDebouncingWindow: reachabilityDebouncingWindow,
                webhooksFromRestEnabled: webhooksFromRestEnabled
            )
        )
    }
}
