public import Twilio_API_Serverless_Types

extension Twilio.Serverless.Path.V1.Service {
    public struct Environments: Sendable {
        package let contract: TwilioServerlessContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Serverless.Path.V1.Service {
    public var environments: Twilio.Serverless.Path.V1.Service.Environments { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.Serverless.Path.V1.Service.Environments {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Serverless.Failure) -> TwilioServerlessContracts.API.V1.Services.Environments.Reply.List {
        try await self.contract.v1.services.environments.list(
            serviceSid: self.serviceSid,
            TwilioServerlessContracts.API.V1.Services.Environments.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(uniqueName: String, domainSuffix: String? = nil) async throws(Twilio.Serverless.Failure) -> Twilio.Serverless.ServiceEnvironment {
        try await self.contract.v1.services.environments.create(
            serviceSid: self.serviceSid,
            TwilioServerlessContracts.API.V1.Services.Environments.Request.Create(uniqueName: uniqueName, domainSuffix: domainSuffix)
        )
    }
}
