public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1 {
    public struct EndUser: Sendable {
        package let contract: TwilioTrusthubContracts.API
        package let sid: String
    }
}

extension Twilio.Trusthub.Path.V1 {
    public func endUser(_ sid: String) -> Twilio.Trusthub.Path.V1.EndUser { .init(contract: contract, sid: sid) }
}

extension Twilio.Trusthub.Path.V1.EndUser {
    public func get() async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.EndUser { try await self.contract.v1.endUsers.get(sid: self.sid) }

    public func update(friendlyName: String? = nil, attributes: [String: String]? = nil) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.EndUser {
        try await self.contract.v1.endUsers.update(sid: self.sid, TwilioTrusthubContracts.API.V1.EndUsers.Request.Update(friendlyName: friendlyName, attributes: attributes))
    }

    public func delete() async throws(Twilio.Trusthub.Failure) { try await self.contract.v1.endUsers.delete(sid: self.sid) }
}
