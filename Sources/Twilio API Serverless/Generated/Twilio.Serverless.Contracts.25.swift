public import Twilio_API_Serverless_Types

extension Twilio.Serverless.Path.V1.Service.Asset {
    public struct Versions: Sendable {
        package let contract: TwilioServerlessContracts.API
        package let serviceSid: String
        package let assetSid: String
    }
}

extension Twilio.Serverless.Path.V1.Service.Asset {
    public var versions: Twilio.Serverless.Path.V1.Service.Asset.Versions { .init(contract: contract, serviceSid: serviceSid, assetSid: assetSid) }
}

extension Twilio.Serverless.Path.V1.Service.Asset.Versions {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Serverless.Failure) -> TwilioServerlessContracts.API.V1.Services.Assets.Versions.Reply.List {
        try await self.contract.v1.services.assets.versions.list(
            serviceSid: self.serviceSid,
            assetSid: self.assetSid,
            TwilioServerlessContracts.API.V1.Services.Assets.Versions.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
