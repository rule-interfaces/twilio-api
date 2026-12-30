public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V2.Channels {
    public struct Senders: Sendable {
        package let contract: TwilioMessagingContracts.API
    }
}

extension Twilio.Messaging.Path.V2.Channels {
    public var senders: Twilio.Messaging.Path.V2.Channels.Senders { .init(contract: contract) }
}

extension Twilio.Messaging.Path.V2.Channels.Senders {
    public func list(
        channel: String,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Messaging.Failure) -> TwilioMessagingContracts.API.V2.Channels.Senders.Reply.List {
        try await self.contract.v2.channels.senders.list(
            TwilioMessagingContracts.API.V2.Channels.Senders.Request.ListQuery(channel: channel, pageSize: pageSize, page: page, pageToken: pageToken)
        ).body
    }

    public func create(
        senderId: String? = nil,
        friendlyName: String? = nil,
        configuration: Twilio.Messaging.V2ChannelsSenderConfiguration? = nil,
        webhook: Twilio.Messaging.V2ChannelsSenderWebhook? = nil,
        profile: Twilio.Messaging.V2ChannelsSenderProfile? = nil
    ) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V2ChannelsSenderResponse {
        try await self.contract.v2.channels.senders.create(
            TwilioMessagingContracts.API.V2.Channels.Senders.Request.Create(senderId: senderId, friendlyName: friendlyName, configuration: configuration, webhook: webhook, profile: profile)
        ).body
    }

    public func listReply(
        channel: String,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Messaging.Failure) -> HTTP.Reply.Message<TwilioMessagingContracts.API.V2.Channels.Senders.Reply.ListHeaders, TwilioMessagingContracts.API.V2.Channels.Senders.Reply.List> {
        try await self.contract.v2.channels.senders.list(TwilioMessagingContracts.API.V2.Channels.Senders.Request.ListQuery(channel: channel, pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func createReply(
        senderId: String? = nil,
        friendlyName: String? = nil,
        configuration: Twilio.Messaging.V2ChannelsSenderConfiguration? = nil,
        webhook: Twilio.Messaging.V2ChannelsSenderWebhook? = nil,
        profile: Twilio.Messaging.V2ChannelsSenderProfile? = nil
    ) async throws(Twilio.Messaging.Failure) -> HTTP.Reply.Message<TwilioMessagingContracts.API.V2.Channels.Senders.Reply.CreateHeaders, Twilio.Messaging.V2ChannelsSenderResponse> {
        try await self.contract.v2.channels.senders.create(
            TwilioMessagingContracts.API.V2.Channels.Senders.Request.Create(senderId: senderId, friendlyName: friendlyName, configuration: configuration, webhook: webhook, profile: profile)
        )
    }
}
