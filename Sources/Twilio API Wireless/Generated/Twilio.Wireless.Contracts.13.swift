public import Twilio_API_Wireless_Types

extension Twilio.Wireless.Path.V1 {
    public struct Sims: Sendable {
        package let contract: TwilioWirelessContracts.API
    }
}

extension Twilio.Wireless.Path.V1 {
    public var sims: Twilio.Wireless.Path.V1.Sims { .init(contract: contract) }
}

extension Twilio.Wireless.Path.V1.Sims {
    public func list(
        status: TwilioWirelessContracts.API.V1.Sims.Request.ListQuery.Status? = nil,
        iccid: String? = nil,
        ratePlan: String? = nil,
        eid: String? = nil,
        simRegistrationCode: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Wireless.Failure) -> TwilioWirelessContracts.API.V1.Sims.Reply.List {
        try await self.contract.v1.sims.list(
            TwilioWirelessContracts.API.V1.Sims.Request.ListQuery(
                status: status,
                iccid: iccid,
                ratePlan: ratePlan,
                eid: eid,
                simRegistrationCode: simRegistrationCode,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        )
    }
}
