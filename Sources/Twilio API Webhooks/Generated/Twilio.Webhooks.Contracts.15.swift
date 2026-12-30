public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Webhooks_Types

extension Twilio.Webhooks.Path.V1.Webhooks {
    public struct AuthProfiles: Sendable {
        package let contract: TwilioWebhooksContracts.API
    }
}

extension Twilio.Webhooks.Path.V1.Webhooks {
    public var authProfiles: Twilio.Webhooks.Path.V1.Webhooks.AuthProfiles { .init(contract: contract) }
}

extension Twilio.Webhooks.Path.V1.Webhooks.AuthProfiles {
    public func list(pageSize: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Webhooks.Failure) -> Twilio.Webhooks.AuthProfileList {
        try await self.contract.v1.webhooks.authProfiles.list(TwilioWebhooksContracts.API.V1.Webhooks.AuthProfiles.Request.ListQuery(pageSize: pageSize, pageToken: pageToken))
    }

    public func create(
        _ headers: TwilioWebhooksContracts.API.V1.Webhooks.AuthProfiles.Request.CreateHeaders,
        _ request: Twilio.Webhooks.PostAuthProfile
    ) async throws(Twilio.Webhooks.Failure) -> Twilio.Webhooks.AuthProfile {
        try await self.contract.v1.webhooks.authProfiles.create(headers, request).body
    }

    public func createReply(
        _ headers: TwilioWebhooksContracts.API.V1.Webhooks.AuthProfiles.Request.CreateHeaders,
        _ request: Twilio.Webhooks.PostAuthProfile
    ) async throws(Twilio.Webhooks.Failure) -> HTTP.Reply.Message<TwilioWebhooksContracts.API.V1.Webhooks.AuthProfiles.Reply.CreateHeaders, Twilio.Webhooks.AuthProfile> {
        try await self.contract.v1.webhooks.authProfiles.create(headers, request)
    }
}
