public import Twilio_API_Supersim_Types

extension Twilio.Supersim.Path.V1 {
    public struct Sims: Sendable {
        package let contract: TwilioSupersimContracts.API
    }
}

extension Twilio.Supersim.Path.V1 {
    public var sims: Twilio.Supersim.Path.V1.Sims { .init(contract: contract) }
}

extension Twilio.Supersim.Path.V1.Sims {
    public func list(
        status: TwilioSupersimContracts.API.V1.Sims.Request.ListQuery.Status? = nil,
        fleet: String? = nil,
        iccid: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Supersim.Failure) -> TwilioSupersimContracts.API.V1.Sims.Reply.List {
        try await self.contract.v1.sims.list(TwilioSupersimContracts.API.V1.Sims.Request.ListQuery(status: status, fleet: fleet, iccid: iccid, pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(iccid: String, registrationCode: String) async throws(Twilio.Supersim.Failure) -> Twilio.Supersim.Sim {
        try await self.contract.v1.sims.create(TwilioSupersimContracts.API.V1.Sims.Request.Create(iccid: iccid, registrationCode: registrationCode))
    }
}
