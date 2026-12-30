public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V1.Service.Compliance.Usa2p {
    public struct Usecases: Sendable {
        package let contract: TwilioMessagingContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Messaging.Path.V1.Service.Compliance.Usa2p {
    public var usecases: Twilio.Messaging.Path.V1.Service.Compliance.Usa2p.Usecases { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.Messaging.Path.V1.Service.Compliance.Usa2p.Usecases {
    public func get(brandRegistrationSid: String? = nil) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1ServiceUsAppToPersonUsecase {
        try await self.contract.v1.services.compliance.usa2p.usecases.get(
            serviceSid: self.serviceSid,
            TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Usecases.Request.GetQuery(brandRegistrationSid: brandRegistrationSid)
        )
    }
}
