public import Twilio_API_Supersim_Types

extension Twilio.Supersim.Path.V1 {
    public struct ESimProfiles: Sendable {
        package let contract: TwilioSupersimContracts.API
    }
}

extension Twilio.Supersim.Path.V1 {
    public var eSimProfiles: Twilio.Supersim.Path.V1.ESimProfiles { .init(contract: contract) }
}

extension Twilio.Supersim.Path.V1.ESimProfiles {
    public func list(
        eid: String? = nil,
        simSid: String? = nil,
        status: TwilioSupersimContracts.API.V1.ESimProfiles.Request.ListQuery.Status? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Supersim.Failure) -> TwilioSupersimContracts.API.V1.ESimProfiles.Reply.List {
        try await self.contract.v1.eSimProfiles.list(
            TwilioSupersimContracts.API.V1.ESimProfiles.Request.ListQuery(eid: eid, simSid: simSid, status: status, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        callbackUrl: String? = nil,
        callbackMethod: TwilioSupersimContracts.API.V1.ESimProfiles.Request.Create.CallbackMethod? = nil,
        generateMatchingId: Bool? = nil,
        eid: String? = nil
    ) async throws(Twilio.Supersim.Failure) -> Twilio.Supersim.EsimProfile {
        try await self.contract.v1.eSimProfiles.create(
            TwilioSupersimContracts.API.V1.ESimProfiles.Request.Create(callbackUrl: callbackUrl, callbackMethod: callbackMethod, generateMatchingId: generateMatchingId, eid: eid)
        )
    }
}
