public import Twilio
public import Twilio_API_Contracts_1
public import Twilio_API_Types

extension Twilio.Path.Account.AvailablePhoneNumber {
    public struct MachineToMachine: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let countryCode: String
    }
}

extension Twilio.Path.Account.AvailablePhoneNumber {
    public var machineToMachine: Twilio.Path.Account.AvailablePhoneNumber.MachineToMachine { .init(contract: contract, accountSid: accountSid, countryCode: countryCode) }
}

extension Twilio.Path.Account.AvailablePhoneNumber.MachineToMachine {
    public func list(
        areaCode: Int64? = nil,
        contains: String? = nil,
        smsEnabled: Bool? = nil,
        mmsEnabled: Bool? = nil,
        voiceEnabled: Bool? = nil,
        excludeAllAddressRequired: Bool? = nil,
        excludeLocalAddressRequired: Bool? = nil,
        excludeForeignAddressRequired: Bool? = nil,
        beta: Bool? = nil,
        nearNumber: String? = nil,
        nearLatLong: String? = nil,
        distance: Int64? = nil,
        inPostalCode: String? = nil,
        inRegion: String? = nil,
        inRateCenter: String? = nil,
        inLata: String? = nil,
        inLocality: String? = nil,
        faxEnabled: Bool? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Failure) -> TwilioContracts1.Accounts.AvailablePhoneNumbers.MachineToMachine.Reply.List {
        try await self.contract.accounts.availablePhoneNumbers.machineToMachine.list(
            accountSid: self.accountSid,
            countryCode: self.countryCode,
            TwilioContracts1.Accounts.AvailablePhoneNumbers.MachineToMachine.Request.ListQuery(
                areaCode: areaCode,
                contains: contains,
                smsEnabled: smsEnabled,
                mmsEnabled: mmsEnabled,
                voiceEnabled: voiceEnabled,
                excludeAllAddressRequired: excludeAllAddressRequired,
                excludeLocalAddressRequired: excludeLocalAddressRequired,
                excludeForeignAddressRequired: excludeForeignAddressRequired,
                beta: beta,
                nearNumber: nearNumber,
                nearLatLong: nearLatLong,
                distance: distance,
                inPostalCode: inPostalCode,
                inRegion: inRegion,
                inRateCenter: inRateCenter,
                inLata: inLata,
                inLocality: inLocality,
                faxEnabled: faxEnabled,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        )
    }
}
