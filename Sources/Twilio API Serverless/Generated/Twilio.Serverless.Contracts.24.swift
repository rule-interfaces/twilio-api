public import Twilio_API_Serverless_Types

extension Twilio.Serverless.Path.V1.Service {
    public struct Asset: Sendable {
        package let contract: TwilioServerlessContracts.API
        package let serviceSid: String
        package let assetSid: String
    }
}

extension Twilio.Serverless.Path.V1.Service {
    public func asset(_ assetSid: String) -> Twilio.Serverless.Path.V1.Service.Asset { .init(contract: contract, serviceSid: serviceSid, assetSid: assetSid) }
}

extension Twilio.Serverless.Path.V1.Service.Asset {
    public func get() async throws(Twilio.Serverless.Failure) -> Twilio.Serverless.ServiceAsset {
        try await self.contract.v1.services.assets.get(serviceSid: self.serviceSid, assetSid: self.assetSid)
    }

    public func update(friendlyName: String) async throws(Twilio.Serverless.Failure) -> Twilio.Serverless.ServiceAsset {
        try await self.contract.v1.services.assets.update(
            serviceSid: self.serviceSid,
            assetSid: self.assetSid,
            TwilioServerlessContracts.API.V1.Services.Assets.Request.Update(friendlyName: friendlyName)
        )
    }

    public func delete() async throws(Twilio.Serverless.Failure) { try await self.contract.v1.services.assets.delete(serviceSid: self.serviceSid, assetSid: self.assetSid) }
}
