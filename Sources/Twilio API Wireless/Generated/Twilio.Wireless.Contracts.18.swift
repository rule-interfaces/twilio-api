public import Coder
public import IETF_RFC_3339
public import Twilio_API_Wireless_Types

extension Twilio.Wireless.Path.V1.Sim {
    public struct UsageRecords: Sendable {
        package let contract: TwilioWirelessContracts.API
        package let simSid: String
    }
}

extension Twilio.Wireless.Path.V1.Sim {
    public var usageRecords: Twilio.Wireless.Path.V1.Sim.UsageRecords { .init(contract: contract, simSid: simSid) }
}

extension Twilio.Wireless.Path.V1.Sim.UsageRecords {
    public func list(
        end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        granularity: TwilioWirelessContracts.API.V1.Sims.UsageRecords.Request.ListQuery.Granularity? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Wireless.Failure) -> TwilioWirelessContracts.API.V1.Sims.UsageRecords.Reply.List {
        try await self.contract.v1.sims.usageRecords.list(
            simSid: self.simSid,
            TwilioWirelessContracts.API.V1.Sims.UsageRecords.Request.ListQuery(end: end, start: start, granularity: granularity, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
