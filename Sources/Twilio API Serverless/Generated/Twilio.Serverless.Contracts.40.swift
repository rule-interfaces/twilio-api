public import Twilio_API_Serverless_Types

extension Twilio.Serverless.Path.V1.Service.Function.Version {
    public struct Content: Sendable {
        package let contract: TwilioServerlessContracts.API
        package let serviceSid: String
        package let functionSid: String
        package let sid: String
    }
}

extension Twilio.Serverless.Path.V1.Service.Function.Version {
    public var content: Twilio.Serverless.Path.V1.Service.Function.Version.Content { .init(contract: contract, serviceSid: serviceSid, functionSid: functionSid, sid: sid) }
}

extension Twilio.Serverless.Path.V1.Service.Function.Version.Content {
    public func get() async throws(Twilio.Serverless.Failure) -> Twilio.Serverless.ServiceFunctionVersionContent {
        try await self.contract.v1.services.functions.versions.content.get(serviceSid: self.serviceSid, functionSid: self.functionSid, sid: self.sid)
    }
}
