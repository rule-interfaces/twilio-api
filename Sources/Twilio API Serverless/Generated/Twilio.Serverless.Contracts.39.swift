public import Twilio_API_Serverless_Types

extension Twilio.Serverless.Path.V1.Service.Function {
    public struct Version: Sendable {
        package let contract: TwilioServerlessContracts.API
        package let serviceSid: String
        package let functionSid: String
        package let sid: String
    }
}

extension Twilio.Serverless.Path.V1.Service.Function {
    public func version(_ sid: String) -> Twilio.Serverless.Path.V1.Service.Function.Version { .init(contract: contract, serviceSid: serviceSid, functionSid: functionSid, sid: sid) }
}

extension Twilio.Serverless.Path.V1.Service.Function.Version {
    public func get() async throws(Twilio.Serverless.Failure) -> Twilio.Serverless.ServiceFunctionVersion {
        try await self.contract.v1.services.functions.versions.get(serviceSid: self.serviceSid, functionSid: self.functionSid, sid: self.sid)
    }
}
