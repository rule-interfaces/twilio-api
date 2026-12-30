public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V2.RegulatoryCompliance {
    public struct EndUsers: Sendable {
        package let contract: TwilioNumbersContracts.API
    }
}

extension Twilio.Numbers.Path.V2.RegulatoryCompliance {
    public var endUsers: Twilio.Numbers.Path.V2.RegulatoryCompliance.EndUsers { .init(contract: contract) }
}

extension Twilio.Numbers.Path.V2.RegulatoryCompliance.EndUsers {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Numbers.Failure) -> TwilioNumbersContracts.API.V2.RegulatoryCompliance.EndUsers.Reply.List {
        try await self.contract.v2.regulatoryCompliance.endUsers.list(
            TwilioNumbersContracts.API.V2.RegulatoryCompliance.EndUsers.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        friendlyName: String,
        type: TwilioNumbersContracts.API.V2.RegulatoryCompliance.EndUsers.Request.Create.TypeValue,
        attributes: [String: String]? = nil
    ) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V2RegulatoryComplianceEndUser {
        try await self.contract.v2.regulatoryCompliance.endUsers.create(
            TwilioNumbersContracts.API.V2.RegulatoryCompliance.EndUsers.Request.Create(friendlyName: friendlyName, type: type, attributes: attributes)
        )
    }
}
