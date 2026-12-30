public import Twilio_API_Supersim_Types

extension Twilio.Supersim.Path.V1.Sim {
    public struct IpAddresses: Sendable {
        package let contract: TwilioSupersimContracts.API
        package let simSid: String
    }
}

extension Twilio.Supersim.Path.V1.Sim {
    public var ipAddresses: Twilio.Supersim.Path.V1.Sim.IpAddresses { .init(contract: contract, simSid: simSid) }
}

extension Twilio.Supersim.Path.V1.Sim.IpAddresses {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Supersim.Failure) -> TwilioSupersimContracts.API.V1.Sims.IpAddresses.Reply.List {
        try await self.contract.v1.sims.ipAddresses.list(simSid: self.simSid, TwilioSupersimContracts.API.V1.Sims.IpAddresses.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }
}
