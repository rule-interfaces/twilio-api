public import Twilio_API_Wireless_Types

extension Twilio.Wireless.Path.V1.Sim {
    public struct DataSessions: Sendable {
        package let contract: TwilioWirelessContracts.API
        package let simSid: String
    }
}

extension Twilio.Wireless.Path.V1.Sim {
    public var dataSessions: Twilio.Wireless.Path.V1.Sim.DataSessions { .init(contract: contract, simSid: simSid) }
}

extension Twilio.Wireless.Path.V1.Sim.DataSessions {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Wireless.Failure) -> TwilioWirelessContracts.API.V1.Sims.DataSessions.Reply.List {
        try await self.contract.v1.sims.dataSessions.list(simSid: self.simSid, TwilioWirelessContracts.API.V1.Sims.DataSessions.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }
}
