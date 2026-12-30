public import Twilio_API_Serverless_Types

extension Twilio.Serverless.Path.V1.Service.Environment {
    public struct Variable: Sendable {
        package let contract: TwilioServerlessContracts.API
        package let serviceSid: String
        package let environmentSid: String
        package let sid: String
    }
}

extension Twilio.Serverless.Path.V1.Service.Environment {
    public func variable(_ sid: String) -> Twilio.Serverless.Path.V1.Service.Environment.Variable { .init(contract: contract, serviceSid: serviceSid, environmentSid: environmentSid, sid: sid) }
}

extension Twilio.Serverless.Path.V1.Service.Environment.Variable {
    public func get() async throws(Twilio.Serverless.Failure) -> Twilio.Serverless.ServiceEnvironmentVariable {
        try await self.contract.v1.services.environments.variables.get(serviceSid: self.serviceSid, environmentSid: self.environmentSid, sid: self.sid)
    }

    public func update(key: String? = nil, value: String? = nil) async throws(Twilio.Serverless.Failure) -> Twilio.Serverless.ServiceEnvironmentVariable {
        try await self.contract.v1.services.environments.variables.update(
            serviceSid: self.serviceSid,
            environmentSid: self.environmentSid,
            sid: self.sid,
            TwilioServerlessContracts.API.V1.Services.Environments.Variables.Request.Update(key: key, value: value)
        )
    }

    public func delete() async throws(Twilio.Serverless.Failure) {
        try await self.contract.v1.services.environments.variables.delete(serviceSid: self.serviceSid, environmentSid: self.environmentSid, sid: self.sid)
    }
}
