public import Twilio_API_Voice_Types

extension Twilio.Voice.Path.V1.DialingPermissions {
    public struct Countries: Sendable {
        package let contract: TwilioVoiceContracts.API
    }
}

extension Twilio.Voice.Path.V1.DialingPermissions {
    public var countries: Twilio.Voice.Path.V1.DialingPermissions.Countries { .init(contract: contract) }
}

extension Twilio.Voice.Path.V1.DialingPermissions.Countries {
    public func list(
        isoCode: String? = nil,
        continent: String? = nil,
        countryCode: String? = nil,
        lowRiskNumbersEnabled: Bool? = nil,
        highRiskSpecialNumbersEnabled: Bool? = nil,
        highRiskTollfraudNumbersEnabled: Bool? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Voice.Failure) -> TwilioVoiceContracts.API.V1.DialingPermissions.Countries.Reply.List {
        try await self.contract.v1.dialingPermissions.countries.list(
            TwilioVoiceContracts.API.V1.DialingPermissions.Countries.Request.ListQuery(
                isoCode: isoCode,
                continent: continent,
                countryCode: countryCode,
                lowRiskNumbersEnabled: lowRiskNumbersEnabled,
                highRiskSpecialNumbersEnabled: highRiskSpecialNumbersEnabled,
                highRiskTollfraudNumbersEnabled: highRiskTollfraudNumbersEnabled,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        )
    }
}
