public import Twilio_API_Serverless_Types

extension Twilio.Serverless.Path.V1.Service.Environment {
    public struct Log: Sendable {
        package let contract: TwilioServerlessContracts.API
        package let serviceSid: String
        package let environmentSid: String
        package let sid: String
    }
}

extension Twilio.Serverless.Path.V1.Service.Environment {
    public func log(_ sid: String) -> Twilio.Serverless.Path.V1.Service.Environment.Log { .init(contract: contract, serviceSid: serviceSid, environmentSid: environmentSid, sid: sid) }
}

extension Twilio.Serverless.Path.V1.Service.Environment.Log {
    public func get() async throws(Twilio.Serverless.Failure) -> Twilio.Serverless.ServiceEnvironmentLog {
        try await self.contract.v1.services.environments.logs.get(serviceSid: self.serviceSid, environmentSid: self.environmentSid, sid: self.sid)
    }
}
