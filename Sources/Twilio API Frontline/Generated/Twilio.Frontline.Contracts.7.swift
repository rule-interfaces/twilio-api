public import Twilio_API_Frontline_Types

extension Twilio.Frontline.Path.V1 {
    public struct User: Sendable {
        package let contract: TwilioFrontlineContracts.API
        package let sid: String
    }
}

extension Twilio.Frontline.Path.V1 {
    public func user(_ sid: String) -> Twilio.Frontline.Path.V1.User { .init(contract: contract, sid: sid) }
}

extension Twilio.Frontline.Path.V1.User {
    public func get() async throws(Twilio.Frontline.Failure) -> Twilio.Frontline.User { try await self.contract.v1.users.get(sid: self.sid) }

    public func update(
        friendlyName: String? = nil,
        avatar: String? = nil,
        state: TwilioFrontlineContracts.API.V1.Users.Request.Update.State? = nil,
        isAvailable: Bool? = nil
    ) async throws(Twilio.Frontline.Failure) -> Twilio.Frontline.User {
        try await self.contract.v1.users.update(sid: self.sid, TwilioFrontlineContracts.API.V1.Users.Request.Update(friendlyName: friendlyName, avatar: avatar, state: state, isAvailable: isAvailable))
    }
}
