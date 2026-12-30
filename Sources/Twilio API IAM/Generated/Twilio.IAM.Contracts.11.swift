public import Twilio_API_IAM_Types

extension Twilio.IAM.Path.V1 {
    public struct Keys: Sendable {
        package let contract: TwilioIAMContracts.API
    }
}

extension Twilio.IAM.Path.V1 {
    public var keys: Twilio.IAM.Path.V1.Keys { .init(contract: contract) }
}

extension Twilio.IAM.Path.V1.Keys {
    public func list(accountSid: String, pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.IAM.Failure) -> TwilioIAMContracts.API.V1.Keys.Reply.List {
        try await self.contract.v1.keys.list(TwilioIAMContracts.API.V1.Keys.Request.ListQuery(accountSid: accountSid, pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(accountSid: String, friendlyName: String? = nil, keyType: String? = nil, policy: [String: String]? = nil) async throws(Twilio.IAM.Failure) -> Twilio.IAM.NewKey {
        try await self.contract.v1.keys.create(TwilioIAMContracts.API.V1.Keys.Request.Create(accountSid: accountSid, friendlyName: friendlyName, keyType: keyType, policy: policy))
    }
}
