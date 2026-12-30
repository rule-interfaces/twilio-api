public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V2.Channels {
    public struct Sender: Sendable {
        package let contract: TwilioMessagingContracts.API
        package let sid: String
    }
}

extension Twilio.Messaging.Path.V2.Channels {
    public func sender(_ sid: String) -> Twilio.Messaging.Path.V2.Channels.Sender { .init(contract: contract, sid: sid) }
}

extension Twilio.Messaging.Path.V2.Channels.Sender {
    public func get() async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V2ChannelsSenderResponse { try await self.contract.v2.channels.senders.get(sid: self.sid).body }

    public func update(
        friendlyName: String? = nil,
        configuration: Twilio.Messaging.V2ChannelsSenderConfiguration? = nil,
        webhook: Twilio.Messaging.V2ChannelsSenderWebhook? = nil,
        profile: Twilio.Messaging.V2ChannelsSenderProfile? = nil
    ) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V2ChannelsSenderUpdateResponse {
        try await self.contract.v2.channels.senders.update(
            sid: self.sid,
            TwilioMessagingContracts.API.V2.Channels.Senders.Request.Update(friendlyName: friendlyName, configuration: configuration, webhook: webhook, profile: profile)
        ).body
    }

    public func delete() async throws(Twilio.Messaging.Failure) { _ = try await self.contract.v2.channels.senders.delete(sid: self.sid) }

    public func getReply() async throws(Twilio.Messaging.Failure) -> HTTP.Reply.Message<TwilioMessagingContracts.API.V2.Channels.Senders.Reply.GetHeaders, Twilio.Messaging.V2ChannelsSenderResponse> {
        try await self.contract.v2.channels.senders.get(sid: self.sid)
    }

    public func updateReply(
        friendlyName: String? = nil,
        configuration: Twilio.Messaging.V2ChannelsSenderConfiguration? = nil,
        webhook: Twilio.Messaging.V2ChannelsSenderWebhook? = nil,
        profile: Twilio.Messaging.V2ChannelsSenderProfile? = nil
    ) async throws(Twilio.Messaging.Failure) -> HTTP.Reply.Message<TwilioMessagingContracts.API.V2.Channels.Senders.Reply.UpdateHeaders, Twilio.Messaging.V2ChannelsSenderUpdateResponse> {
        try await self.contract.v2.channels.senders.update(
            sid: self.sid,
            TwilioMessagingContracts.API.V2.Channels.Senders.Request.Update(friendlyName: friendlyName, configuration: configuration, webhook: webhook, profile: profile)
        )
    }

    public func deleteReply() async throws(Twilio.Messaging.Failure) -> HTTP.Reply.Message<TwilioMessagingContracts.API.V2.Channels.Senders.Reply.DeleteHeaders, HTTP.Reply.Nothing> {
        try await self.contract.v2.channels.senders.delete(sid: self.sid)
    }
}
