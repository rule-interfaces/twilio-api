public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Verify_Types

extension Twilio.Verify.Path.V2.Service.Entity {
    public struct Challenge: Sendable {
        package let contract: TwilioVerifyContracts.API
        package let serviceSid: String
        package let identity: String
        package let challengeSid: String
    }
}

extension Twilio.Verify.Path.V2.Service.Entity {
    public func challenge(_ challengeSid: String) -> Twilio.Verify.Path.V2.Service.Entity.Challenge {
        .init(contract: contract, serviceSid: serviceSid, identity: identity, challengeSid: challengeSid)
    }
}

extension Twilio.Verify.Path.V2.Service.Entity.Challenge {
    public func createNotification(ttl: Int64? = nil) async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceEntityChallengeNotification {
        try await self.contract.v2.services.entities.challenges.createNotification(
            serviceSid: self.serviceSid,
            identity: self.identity,
            challengeSid: self.challengeSid,
            TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Request.CreateNotification(ttl: ttl)
        )
    }

    public func get() async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceEntityChallenge {
        try await self.contract.v2.services.entities.challenges.get(serviceSid: self.serviceSid, identity: self.identity, challengeSid: self.challengeSid).body
    }

    public func update(authPayload: String? = nil, metadata: [String: String]? = nil) async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceEntityChallenge {
        try await self.contract.v2.services.entities.challenges.update(
            serviceSid: self.serviceSid,
            identity: self.identity,
            challengeSid: self.challengeSid,
            TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Request.Update(authPayload: authPayload, metadata: metadata)
        ).body
    }

    public func getReply() async throws(Twilio.Verify.Failure) -> HTTP.Reply.Message<TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Reply.GetHeaders, Twilio.Verify.ServiceEntityChallenge> {
        try await self.contract.v2.services.entities.challenges.get(serviceSid: self.serviceSid, identity: self.identity, challengeSid: self.challengeSid)
    }

    public func updateReply(
        authPayload: String? = nil,
        metadata: [String: String]? = nil
    ) async throws(Twilio.Verify.Failure) -> HTTP.Reply.Message<TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Reply.UpdateHeaders, Twilio.Verify.ServiceEntityChallenge> {
        try await self.contract.v2.services.entities.challenges.update(
            serviceSid: self.serviceSid,
            identity: self.identity,
            challengeSid: self.challengeSid,
            TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Request.Update(authPayload: authPayload, metadata: metadata)
        )
    }
}
