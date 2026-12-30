public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V2.RegulatoryCompliance {
    public struct EndUser: Sendable {
        package let contract: TwilioNumbersContracts.API
        package let sid: String
    }
}

extension Twilio.Numbers.Path.V2.RegulatoryCompliance {
    public func endUser(_ sid: String) -> Twilio.Numbers.Path.V2.RegulatoryCompliance.EndUser { .init(contract: contract, sid: sid) }
}

extension Twilio.Numbers.Path.V2.RegulatoryCompliance.EndUser {
    public func get() async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V2RegulatoryComplianceEndUser { try await self.contract.v2.regulatoryCompliance.endUsers.get(sid: self.sid) }

    public func update(friendlyName: String? = nil, attributes: [String: String]? = nil) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V2RegulatoryComplianceEndUser {
        try await self.contract.v2.regulatoryCompliance.endUsers.update(
            sid: self.sid,
            TwilioNumbersContracts.API.V2.RegulatoryCompliance.EndUsers.Request.Update(friendlyName: friendlyName, attributes: attributes)
        )
    }

    public func delete() async throws(Twilio.Numbers.Failure) { try await self.contract.v2.regulatoryCompliance.endUsers.delete(sid: self.sid) }
}
