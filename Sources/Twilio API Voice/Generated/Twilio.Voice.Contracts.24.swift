public import Twilio_API_Voice_Types

extension Twilio.Voice.Path.V1.DialingPermissions.Country {
    public struct HighRiskSpecialPrefixes: Sendable {
        package let contract: TwilioVoiceContracts.API
        package let isoCode: String
    }
}

extension Twilio.Voice.Path.V1.DialingPermissions.Country {
    public var highRiskSpecialPrefixes: Twilio.Voice.Path.V1.DialingPermissions.Country.HighRiskSpecialPrefixes { .init(contract: contract, isoCode: isoCode) }
}

extension Twilio.Voice.Path.V1.DialingPermissions.Country.HighRiskSpecialPrefixes {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Voice.Failure) -> TwilioVoiceContracts.API.V1.DialingPermissions.Countries.HighRiskSpecialPrefixes.Reply.List {
        try await self.contract.v1.dialingPermissions.countries.highRiskSpecialPrefixes.list(
            isoCode: self.isoCode,
            TwilioVoiceContracts.API.V1.DialingPermissions.Countries.HighRiskSpecialPrefixes.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
