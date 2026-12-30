public import Twilio_API_IAM_Types

extension Twilio.IAM.Path.V1 {
    public struct Key: Sendable {
        package let contract: TwilioIAMContracts.API
        package let sid: String
    }
}

extension Twilio.IAM.Path.V1 {
    public func key(_ sid: String) -> Twilio.IAM.Path.V1.Key { .init(contract: contract, sid: sid) }
}

extension Twilio.IAM.Path.V1.Key {
    public func get() async throws(Twilio.IAM.Failure) -> Twilio.IAM.Key { try await self.contract.v1.keys.get(sid: self.sid) }

    public func update(friendlyName: String? = nil, policy: [String: String]? = nil) async throws(Twilio.IAM.Failure) -> Twilio.IAM.Key {
        try await self.contract.v1.keys.update(sid: self.sid, TwilioIAMContracts.API.V1.Keys.Request.Update(friendlyName: friendlyName, policy: policy))
    }

    public func delete() async throws(Twilio.IAM.Failure) { try await self.contract.v1.keys.delete(sid: self.sid) }
}
