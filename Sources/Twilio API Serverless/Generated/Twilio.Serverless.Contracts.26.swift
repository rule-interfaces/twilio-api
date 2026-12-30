public import Twilio_API_Serverless_Types

extension Twilio.Serverless.Path.V1.Service.Asset {
    public struct Version: Sendable {
        package let contract: TwilioServerlessContracts.API
        package let serviceSid: String
        package let assetSid: String
        package let sid: String
    }
}

extension Twilio.Serverless.Path.V1.Service.Asset {
    public func version(_ sid: String) -> Twilio.Serverless.Path.V1.Service.Asset.Version { .init(contract: contract, serviceSid: serviceSid, assetSid: assetSid, sid: sid) }
}

extension Twilio.Serverless.Path.V1.Service.Asset.Version {
    public func get() async throws(Twilio.Serverless.Failure) -> Twilio.Serverless.ServiceAssetVersion {
        try await self.contract.v1.services.assets.versions.get(serviceSid: self.serviceSid, assetSid: self.assetSid, sid: self.sid)
    }
}
