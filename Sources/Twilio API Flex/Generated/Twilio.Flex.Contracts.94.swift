public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V2.Instance {
    public struct User: Sendable {
        package let contract: TwilioFlexContracts.API
        package let instanceSid: String
        package let flexUserSid: String
    }
}

extension Twilio.Flex.Path.V2.Instance {
    public func user(_ flexUserSid: String) -> Twilio.Flex.Path.V2.Instance.User { .init(contract: contract, instanceSid: instanceSid, flexUserSid: flexUserSid) }
}

extension Twilio.Flex.Path.V2.Instance.User {
    public func get() async throws(Twilio.Flex.Failure) -> Twilio.Flex.V2FlexUser { try await self.contract.v2.instances.users.get(instanceSid: self.instanceSid, flexUserSid: self.flexUserSid) }

    public func update(email: String? = nil, userSid: String? = nil, locale: String? = nil) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V2FlexUser {
        try await self.contract.v2.instances.users.update(
            instanceSid: self.instanceSid,
            flexUserSid: self.flexUserSid,
            TwilioFlexContracts.API.V2.Instances.Users.Request.Update(email: email, userSid: userSid, locale: locale)
        )
    }
}
