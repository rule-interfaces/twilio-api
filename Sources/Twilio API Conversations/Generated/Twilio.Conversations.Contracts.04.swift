import Twilio_API_Conversations_Contracts_1
public import Twilio_API_Conversations_Types

extension Twilio.Conversations.Path.V1 {
    public struct Configuration: Sendable {
        package let contract: TwilioConversationsContracts.API
    }
}

extension Twilio.Conversations.Path.V1 {
    public var configuration: Twilio.Conversations.Path.V1.Configuration { .init(contract: contract) }
}

extension Twilio.Conversations.Path.V1.Configuration {
    public func get() async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1Configuration { try await self.contract.v1.configuration.get() }

    public func update(
        defaultChatServiceSid: String? = nil,
        defaultMessagingServiceSid: String? = nil,
        defaultInactiveTimer: String? = nil,
        defaultClosedTimer: String? = nil
    ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1Configuration {
        try await self.contract.v1.configuration.update(
            TwilioConversationsContracts1.V1.Configuration.Request.Update(
                defaultChatServiceSid: defaultChatServiceSid,
                defaultMessagingServiceSid: defaultMessagingServiceSid,
                defaultInactiveTimer: defaultInactiveTimer,
                defaultClosedTimer: defaultClosedTimer
            )
        )
    }
}
