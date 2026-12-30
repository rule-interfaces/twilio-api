public import Twilio_API_Preview_Types

extension Twilio.Preview.Path.Wireless {
    public struct Sims: Sendable {
        package let contract: TwilioPreviewContracts.API
    }
}

extension Twilio.Preview.Path.Wireless {
    public var sims: Twilio.Preview.Path.Wireless.Sims { .init(contract: contract) }
}

extension Twilio.Preview.Path.Wireless.Sims {
    public func list(
        status: String? = nil,
        iccid: String? = nil,
        ratePlan: String? = nil,
        eid: String? = nil,
        simRegistrationCode: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Preview.Failure) -> TwilioPreviewContracts.API.Wireless.Sims.Reply.List {
        try await self.contract.wireless.sims.list(
            TwilioPreviewContracts.API.Wireless.Sims.Request.ListQuery(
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
