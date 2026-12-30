public import Twilio_API_Serverless_Types

extension Twilio.Serverless.Path.V1.Service.Build {
    public struct StatusDetails: Sendable {
        package let contract: TwilioServerlessContracts.API
        package let serviceSid: String
        package let sid: String
    }
}

extension Twilio.Serverless.Path.V1.Service.Build {
    public var statusDetails: Twilio.Serverless.Path.V1.Service.Build.StatusDetails { .init(contract: contract, serviceSid: serviceSid, sid: sid) }
}

extension Twilio.Serverless.Path.V1.Service.Build.StatusDetails {
    public func get() async throws(Twilio.Serverless.Failure) -> Twilio.Serverless.ServiceBuildStatusDetails {
        try await self.contract.v1.services.builds.statusDetails.get(serviceSid: self.serviceSid, sid: self.sid)
    }
}
