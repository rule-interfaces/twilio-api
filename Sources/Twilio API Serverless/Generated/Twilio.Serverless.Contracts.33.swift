public import Twilio_API_Serverless_Types

extension Twilio.Serverless.Path.V1.Service.Environment {
    public struct Variables: Sendable {
        package let contract: TwilioServerlessContracts.API
        package let serviceSid: String
        package let environmentSid: String
    }
}

extension Twilio.Serverless.Path.V1.Service.Environment {
    public var variables: Twilio.Serverless.Path.V1.Service.Environment.Variables { .init(contract: contract, serviceSid: serviceSid, environmentSid: environmentSid) }
}

extension Twilio.Serverless.Path.V1.Service.Environment.Variables {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Serverless.Failure) -> TwilioServerlessContracts.API.V1.Services.Environments.Variables.Reply.List {
        try await self.contract.v1.services.environments.variables.list(
            serviceSid: self.serviceSid,
            environmentSid: self.environmentSid,
            TwilioServerlessContracts.API.V1.Services.Environments.Variables.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(key: String, value: String) async throws(Twilio.Serverless.Failure) -> Twilio.Serverless.ServiceEnvironmentVariable {
        try await self.contract.v1.services.environments.variables.create(
            serviceSid: self.serviceSid,
            environmentSid: self.environmentSid,
            TwilioServerlessContracts.API.V1.Services.Environments.Variables.Request.Create(key: key, value: value)
        )
    }
}
