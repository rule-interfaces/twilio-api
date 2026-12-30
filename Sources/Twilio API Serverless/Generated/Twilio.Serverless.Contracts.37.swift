public import Twilio_API_Serverless_Types

extension Twilio.Serverless.Path.V1.Service {
    public struct Function: Sendable {
        package let contract: TwilioServerlessContracts.API
        package let serviceSid: String
        package let functionSid: String
    }
}

extension Twilio.Serverless.Path.V1.Service {
    public func function(_ functionSid: String) -> Twilio.Serverless.Path.V1.Service.Function { .init(contract: contract, serviceSid: serviceSid, functionSid: functionSid) }
}

extension Twilio.Serverless.Path.V1.Service.Function {
    public func get() async throws(Twilio.Serverless.Failure) -> Twilio.Serverless.ServiceFunction {
        try await self.contract.v1.services.functions.get(serviceSid: self.serviceSid, functionSid: self.functionSid)
    }

    public func update(friendlyName: String) async throws(Twilio.Serverless.Failure) -> Twilio.Serverless.ServiceFunction {
        try await self.contract.v1.services.functions.update(
            serviceSid: self.serviceSid,
            functionSid: self.functionSid,
            TwilioServerlessContracts.API.V1.Services.Functions.Request.Update(friendlyName: friendlyName)
        )
    }

    public func delete() async throws(Twilio.Serverless.Failure) { try await self.contract.v1.services.functions.delete(serviceSid: self.serviceSid, functionSid: self.functionSid) }
}
