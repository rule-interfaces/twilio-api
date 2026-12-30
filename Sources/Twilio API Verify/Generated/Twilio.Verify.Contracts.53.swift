public import Coder
public import IETF_RFC_3339
public import Twilio_API_Verify_Types

extension Twilio.Verify.Path.V2.Service.Entity {
    public struct Challenges: Sendable {
        package let contract: TwilioVerifyContracts.API
        package let serviceSid: String
        package let identity: String
    }
}

extension Twilio.Verify.Path.V2.Service.Entity {
    public var challenges: Twilio.Verify.Path.V2.Service.Entity.Challenges { .init(contract: contract, serviceSid: serviceSid, identity: identity) }
}

extension Twilio.Verify.Path.V2.Service.Entity.Challenges {
    public func list(
        factorSid: String? = nil,
        status: TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Request.ListQuery.Status? = nil,
        order: TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Request.ListQuery.Order? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Verify.Failure) -> TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Reply.List {
        try await self.contract.v2.services.entities.challenges.list(
            serviceSid: self.serviceSid,
            identity: self.identity,
            TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Request.ListQuery(factorSid: factorSid, status: status, order: order, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        factorSid: String,
        expirationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        detailsMessage: String? = nil,
        detailsFields: [[String: String]]? = nil,
        hiddenDetails: [String: String]? = nil,
        authPayload: String? = nil
    ) async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceEntityChallenge {
        try await self.contract.v2.services.entities.challenges.create(
            serviceSid: self.serviceSid,
            identity: self.identity,
            TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Request.Create(
                factorSid: factorSid,
                expirationDate: expirationDate,
                detailsMessage: detailsMessage,
                detailsFields: detailsFields,
                hiddenDetails: hiddenDetails,
                authPayload: authPayload
            )
        )
    }
}
