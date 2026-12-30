public import Twilio_API_Trunking_Types

extension Twilio.Trunking.Path.V1.Trunk {
    public struct PhoneNumbers: Sendable {
        package let contract: TwilioTrunkingContracts.API
        package let trunkSid: String
    }
}

extension Twilio.Trunking.Path.V1.Trunk {
    public var phoneNumbers: Twilio.Trunking.Path.V1.Trunk.PhoneNumbers { .init(contract: contract, trunkSid: trunkSid) }
}

extension Twilio.Trunking.Path.V1.Trunk.PhoneNumbers {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Trunking.Failure) -> TwilioTrunkingContracts.API.V1.Trunks.PhoneNumbers.Reply.List {
        try await self.contract.v1.trunks.phoneNumbers.list(
            trunkSid: self.trunkSid,
            TwilioTrunkingContracts.API.V1.Trunks.PhoneNumbers.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(phoneNumberSid: String) async throws(Twilio.Trunking.Failure) -> Twilio.Trunking.TrunkPhoneNumber {
        try await self.contract.v1.trunks.phoneNumbers.create(trunkSid: self.trunkSid, TwilioTrunkingContracts.API.V1.Trunks.PhoneNumbers.Request.Create(phoneNumberSid: phoneNumberSid))
    }
}
