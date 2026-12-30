public import Twilio_API_Serverless_Types

extension Twilio.Serverless.Path.V1.Service {
    public struct Build: Sendable {
        package let contract: TwilioServerlessContracts.API
        package let serviceSid: String
        package let sid: String
    }
}

extension Twilio.Serverless.Path.V1.Service {
    public func build(_ sid: String) -> Twilio.Serverless.Path.V1.Service.Build { .init(contract: contract, serviceSid: serviceSid, sid: sid) }
}

extension Twilio.Serverless.Path.V1.Service.Build {
    public func get() async throws(Twilio.Serverless.Failure) -> Twilio.Serverless.ServiceBuild { try await self.contract.v1.services.builds.get(serviceSid: self.serviceSid, sid: self.sid) }

    public func delete() async throws(Twilio.Serverless.Failure) { try await self.contract.v1.services.builds.delete(serviceSid: self.serviceSid, sid: self.sid) }
}
