public import Twilio_API_Serverless_Types

extension Twilio.Serverless.Path.V1 {
    public struct Service: Sendable {
        package let contract: TwilioServerlessContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Serverless.Path.V1 {
    public func service(_ serviceSid: String) -> Twilio.Serverless.Path.V1.Service { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.Serverless.Path.V1.Service {
    public func get() async throws(Twilio.Serverless.Failure) -> Twilio.Serverless.Service { try await self.contract.v1.services.get(serviceSid: self.serviceSid) }

    public func update(includeCredentials: Bool? = nil, friendlyName: String? = nil, uiEditable: Bool? = nil) async throws(Twilio.Serverless.Failure) -> Twilio.Serverless.Service {
        try await self.contract.v1.services.update(
            serviceSid: self.serviceSid,
            TwilioServerlessContracts.API.V1.Services.Request.Update(includeCredentials: includeCredentials, friendlyName: friendlyName, uiEditable: uiEditable)
        )
    }

    public func delete() async throws(Twilio.Serverless.Failure) { try await self.contract.v1.services.delete(serviceSid: self.serviceSid) }
}
