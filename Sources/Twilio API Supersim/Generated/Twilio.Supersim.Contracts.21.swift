public import Twilio_API_Supersim_Types

extension Twilio.Supersim.Path.V1 {
    public struct Networks: Sendable {
        package let contract: TwilioSupersimContracts.API
    }
}

extension Twilio.Supersim.Path.V1 {
    public var networks: Twilio.Supersim.Path.V1.Networks { .init(contract: contract) }
}

extension Twilio.Supersim.Path.V1.Networks {
    public func list(
        isoCountry: String? = nil,
        mcc: String? = nil,
        mnc: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Supersim.Failure) -> TwilioSupersimContracts.API.V1.Networks.Reply.List {
        try await self.contract.v1.networks.list(
            TwilioSupersimContracts.API.V1.Networks.Request.ListQuery(isoCountry: isoCountry, mcc: mcc, mnc: mnc, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
