public import Twilio_API_Serverless_Types

extension Twilio.Serverless.Path.V1.Service {
    public struct Assets: Sendable {
        package let contract: TwilioServerlessContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Serverless.Path.V1.Service {
    public var assets: Twilio.Serverless.Path.V1.Service.Assets { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.Serverless.Path.V1.Service.Assets {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Serverless.Failure) -> TwilioServerlessContracts.API.V1.Services.Assets.Reply.List {
        try await self.contract.v1.services.assets.list(
            serviceSid: self.serviceSid,
            TwilioServerlessContracts.API.V1.Services.Assets.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(friendlyName: String) async throws(Twilio.Serverless.Failure) -> Twilio.Serverless.ServiceAsset {
        try await self.contract.v1.services.assets.create(serviceSid: self.serviceSid, TwilioServerlessContracts.API.V1.Services.Assets.Request.Create(friendlyName: friendlyName))
    }
}
