public import Twilio_API_Serverless_Types

extension Twilio.Serverless.Path.V1.Service {
    public struct Builds: Sendable {
        package let contract: TwilioServerlessContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Serverless.Path.V1.Service {
    public var builds: Twilio.Serverless.Path.V1.Service.Builds { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.Serverless.Path.V1.Service.Builds {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Serverless.Failure) -> TwilioServerlessContracts.API.V1.Services.Builds.Reply.List {
        try await self.contract.v1.services.builds.list(
            serviceSid: self.serviceSid,
            TwilioServerlessContracts.API.V1.Services.Builds.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        assetVersions: [String]? = nil,
        functionVersions: [String]? = nil,
        dependencies: String? = nil,
        runtime: String? = nil
    ) async throws(Twilio.Serverless.Failure) -> Twilio.Serverless.ServiceBuild {
        try await self.contract.v1.services.builds.create(
            serviceSid: self.serviceSid,
            TwilioServerlessContracts.API.V1.Services.Builds.Request.Create(assetVersions: assetVersions, functionVersions: functionVersions, dependencies: dependencies, runtime: runtime)
        )
    }
}
