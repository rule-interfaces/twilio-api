public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V1.Services {
    public struct Usecases: Sendable {
        package let contract: TwilioMessagingContracts.API
    }
}

extension Twilio.Messaging.Path.V1.Services {
    public var usecases: Twilio.Messaging.Path.V1.Services.Usecases { .init(contract: contract) }
}

extension Twilio.Messaging.Path.V1.Services.Usecases {
    public func get() async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1Usecase { try await self.contract.v1.services.usecases.get() }
}
