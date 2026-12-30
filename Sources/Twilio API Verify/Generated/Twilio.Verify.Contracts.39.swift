public import Twilio_API_Verify_Types

extension Twilio.Verify.Path.V2.Service {
    public struct MessagingConfigurations: Sendable {
        package let contract: TwilioVerifyContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Verify.Path.V2.Service {
    public var messagingConfigurations: Twilio.Verify.Path.V2.Service.MessagingConfigurations { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.Verify.Path.V2.Service.MessagingConfigurations {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Verify.Failure) -> TwilioVerifyContracts.API.V2.Services.MessagingConfigurations.Reply.List {
        try await self.contract.v2.services.messagingConfigurations.list(
            serviceSid: self.serviceSid,
            TwilioVerifyContracts.API.V2.Services.MessagingConfigurations.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(country: String, messagingServiceSid: String) async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceMessagingConfiguration {
        try await self.contract.v2.services.messagingConfigurations.create(
            serviceSid: self.serviceSid,
            TwilioVerifyContracts.API.V2.Services.MessagingConfigurations.Request.Create(country: country, messagingServiceSid: messagingServiceSid)
        )
    }
}
