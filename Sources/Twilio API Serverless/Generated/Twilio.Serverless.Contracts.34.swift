public import Twilio_API_Serverless_Types

extension Twilio.Serverless.Path.V1.Service.Environment {
    public struct Deployment: Sendable {
        package let contract: TwilioServerlessContracts.API
        package let serviceSid: String
        package let environmentSid: String
        package let sid: String
    }
}

extension Twilio.Serverless.Path.V1.Service.Environment {
    public func deployment(_ sid: String) -> Twilio.Serverless.Path.V1.Service.Environment.Deployment { .init(contract: contract, serviceSid: serviceSid, environmentSid: environmentSid, sid: sid) }
}

extension Twilio.Serverless.Path.V1.Service.Environment.Deployment {
    public func get() async throws(Twilio.Serverless.Failure) -> Twilio.Serverless.ServiceEnvironmentDeployment {
        try await self.contract.v1.services.environments.deployments.get(serviceSid: self.serviceSid, environmentSid: self.environmentSid, sid: self.sid)
    }
}
