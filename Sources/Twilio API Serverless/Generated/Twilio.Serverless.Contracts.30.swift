public import Twilio_API_Serverless_Types

extension Twilio.Serverless.Path.V1.Service {
    public struct Environment: Sendable {
        package let contract: TwilioServerlessContracts.API
        package let serviceSid: String
        package let environmentSid: String
    }
}

extension Twilio.Serverless.Path.V1.Service {
    public func environment(_ environmentSid: String) -> Twilio.Serverless.Path.V1.Service.Environment { .init(contract: contract, serviceSid: serviceSid, environmentSid: environmentSid) }
}

extension Twilio.Serverless.Path.V1.Service.Environment {
    public func get() async throws(Twilio.Serverless.Failure) -> Twilio.Serverless.ServiceEnvironment {
        try await self.contract.v1.services.environments.get(serviceSid: self.serviceSid, environmentSid: self.environmentSid)
    }

    public func delete() async throws(Twilio.Serverless.Failure) { try await self.contract.v1.services.environments.delete(serviceSid: self.serviceSid, environmentSid: self.environmentSid) }
}
