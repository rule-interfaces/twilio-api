public import Coder
public import IETF_RFC_3339
public import Twilio_API_Wireless_Types

extension Twilio.Wireless.Path.V1 {
    public struct UsageRecords: Sendable {
        package let contract: TwilioWirelessContracts.API
    }
}

extension Twilio.Wireless.Path.V1 {
    public var usageRecords: Twilio.Wireless.Path.V1.UsageRecords { .init(contract: contract) }
}

extension Twilio.Wireless.Path.V1.UsageRecords {
    public func list(
        end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        granularity: TwilioWirelessContracts.API.V1.UsageRecords.Request.ListQuery.Granularity? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Wireless.Failure) -> TwilioWirelessContracts.API.V1.UsageRecords.Reply.List {
        try await self.contract.v1.usageRecords.list(
            TwilioWirelessContracts.API.V1.UsageRecords.Request.ListQuery(end: end, start: start, granularity: granularity, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
