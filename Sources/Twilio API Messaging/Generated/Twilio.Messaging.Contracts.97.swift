public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V3.Indicators {
    public struct Typing: Sendable {
        package let contract: TwilioMessagingContracts.API
    }
}

extension Twilio.Messaging.Path.V3.Indicators {
    public var typing: Twilio.Messaging.Path.V3.Indicators.Typing { .init(contract: contract) }
}

extension Twilio.Messaging.Path.V3.Indicators.Typing {
    public func create(_ request: Twilio.Messaging.TypingIndicatorRequest) async throws(Twilio.Messaging.Failure) -> TwilioMessagingContracts.API.V3.Indicators.Typing.Reply.Create {
        try await self.contract.v3.indicators.typing.create(request)
    }
}
