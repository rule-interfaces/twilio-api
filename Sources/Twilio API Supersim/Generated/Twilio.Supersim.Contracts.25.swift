public import Coder
public import IETF_RFC_3339
public import Twilio_API_Supersim_Types

extension Twilio.Supersim.Path.V1 {
    public struct UsageRecords: Sendable {
        package let contract: TwilioSupersimContracts.API
    }
}

extension Twilio.Supersim.Path.V1 {
    public var usageRecords: Twilio.Supersim.Path.V1.UsageRecords { .init(contract: contract) }
}

extension Twilio.Supersim.Path.V1.UsageRecords {
    public func list(
        sim: String? = nil,
        fleet: String? = nil,
        network: String? = nil,
        isoCountry: String? = nil,
        group: TwilioSupersimContracts.API.V1.UsageRecords.Request.ListQuery.Group? = nil,
        granularity: TwilioSupersimContracts.API.V1.UsageRecords.Request.ListQuery.Granularity? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Supersim.Failure) -> TwilioSupersimContracts.API.V1.UsageRecords.Reply.List {
        try await self.contract.v1.usageRecords.list(
            TwilioSupersimContracts.API.V1.UsageRecords.Request.ListQuery(
                sim: sim,
                fleet: fleet,
                network: network,
                isoCountry: isoCountry,
                group: group,
                granularity: granularity,
                startTime: startTime,
                endTime: endTime,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        )
    }
}
