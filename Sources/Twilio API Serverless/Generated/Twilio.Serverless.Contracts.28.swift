public import Twilio_API_Serverless_Types

extension Twilio.Serverless.Path.V1.Service.Build {
    public struct Status: Sendable {
        package let contract: TwilioServerlessContracts.API
        package let serviceSid: String
        package let sid: String
    }
}

extension Twilio.Serverless.Path.V1.Service.Build {
    public var status: Twilio.Serverless.Path.V1.Service.Build.Status { .init(contract: contract, serviceSid: serviceSid, sid: sid) }
}

extension Twilio.Serverless.Path.V1.Service.Build.Status {
    public func get() async throws(Twilio.Serverless.Failure) -> Twilio.Serverless.ServiceBuildStatus {
        try await self.contract.v1.services.builds.status.get(serviceSid: self.serviceSid, sid: self.sid)
    }
}
