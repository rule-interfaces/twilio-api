public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V2.Indicators {
    public struct Typing: Sendable {
        package let contract: TwilioMessagingContracts.API
    }
}

extension Twilio.Messaging.Path.V2.Indicators {
    public var typing: Twilio.Messaging.Path.V2.Indicators.Typing { .init(contract: contract) }
}

extension Twilio.Messaging.Path.V2.Indicators.Typing {
    public func create(messageId: String) async throws(Twilio.Messaging.Failure) -> TwilioMessagingContracts.API.V2.Indicators.Typing.Reply.Create {
        try await self.contract.v2.indicators.typing.create(TwilioMessagingContracts.API.V2.Indicators.Typing.Request.Create(messageId: messageId))
    }
}
