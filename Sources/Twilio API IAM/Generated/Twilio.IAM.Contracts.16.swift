public import Twilio_API_IAM_Types

extension Twilio.IAM.Path.V1.Account {
    public struct OAuthApp: Sendable {
        package let contract: TwilioIAMContracts.API
        package let sid: String
    }
}

extension Twilio.IAM.Path.V1.Account {
    public func oAuthApp(_ sid: String) -> Twilio.IAM.Path.V1.Account.OAuthApp { .init(contract: contract, sid: sid) }
}

extension Twilio.IAM.Path.V1.Account.OAuthApp {
    public func update(
        type: String? = nil,
        friendlyName: String? = nil,
        description: String? = nil,
        policy: TwilioIAMContracts.API.V1.Account.OAuthApps.Request.Update.Policy? = nil,
        accessTokenTtl: Int64? = nil
    ) async throws(Twilio.IAM.Failure) -> Twilio.IAM.AccountVendorOauthAppCreateUpdateResponse {
        try await self.contract.v1.account.oAuthApps.update(
            sid: self.sid,
            TwilioIAMContracts.API.V1.Account.OAuthApps.Request.Update(type: type, friendlyName: friendlyName, description: description, policy: policy, accessTokenTtl: accessTokenTtl)
        )
    }

    public func delete() async throws(Twilio.IAM.Failure) { try await self.contract.v1.account.oAuthApps.delete(sid: self.sid) }
}
