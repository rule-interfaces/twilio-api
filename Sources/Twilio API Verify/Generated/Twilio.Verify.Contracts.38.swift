public import Twilio_API_Verify_Types

extension Twilio.Verify.Path.V2.Service {
    public struct Entities: Sendable {
        package let contract: TwilioVerifyContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Verify.Path.V2.Service {
    public var entities: Twilio.Verify.Path.V2.Service.Entities { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.Verify.Path.V2.Service.Entities {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Verify.Failure) -> TwilioVerifyContracts.API.V2.Services.Entities.Reply.List {
        try await self.contract.v2.services.entities.list(
            serviceSid: self.serviceSid,
            TwilioVerifyContracts.API.V2.Services.Entities.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(identity: String) async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceEntity {
        try await self.contract.v2.services.entities.create(serviceSid: self.serviceSid, TwilioVerifyContracts.API.V2.Services.Entities.Request.Create(identity: identity))
    }
}
