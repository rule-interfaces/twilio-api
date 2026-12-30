public import Twilio_API_Serverless_Types

extension Twilio.Serverless.Path.V1.Service.Environment {
    public struct Deployments: Sendable {
        package let contract: TwilioServerlessContracts.API
        package let serviceSid: String
        package let environmentSid: String
    }
}

extension Twilio.Serverless.Path.V1.Service.Environment {
    public var deployments: Twilio.Serverless.Path.V1.Service.Environment.Deployments { .init(contract: contract, serviceSid: serviceSid, environmentSid: environmentSid) }
}

extension Twilio.Serverless.Path.V1.Service.Environment.Deployments {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Serverless.Failure) -> TwilioServerlessContracts.API.V1.Services.Environments.Deployments.Reply.List {
        try await self.contract.v1.services.environments.deployments.list(
            serviceSid: self.serviceSid,
            environmentSid: self.environmentSid,
            TwilioServerlessContracts.API.V1.Services.Environments.Deployments.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(buildSid: String? = nil, isPlugin: Bool? = nil) async throws(Twilio.Serverless.Failure) -> Twilio.Serverless.ServiceEnvironmentDeployment {
        try await self.contract.v1.services.environments.deployments.create(
            serviceSid: self.serviceSid,
            environmentSid: self.environmentSid,
            TwilioServerlessContracts.API.V1.Services.Environments.Deployments.Request.Create(buildSid: buildSid, isPlugin: isPlugin)
        )
    }
}
