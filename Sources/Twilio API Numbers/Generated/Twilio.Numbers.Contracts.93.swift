public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V2.ShortCodes {
    public struct Applications: Sendable {
        package let contract: TwilioNumbersContracts.API
    }
}

extension Twilio.Numbers.Path.V2.ShortCodes {
    public var applications: Twilio.Numbers.Path.V2.ShortCodes.Applications { .init(contract: contract) }
}

extension Twilio.Numbers.Path.V2.ShortCodes.Applications {
    public func list(
        accountSid: String? = nil,
        isoCountry: String? = nil,
        status: String? = nil,
        friendlyName: String? = nil,
        sid: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil
    ) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.ShortCodeApplicationResponsePage {
        try await self.contract.v2.shortCodes.applications.list(
            TwilioNumbersContracts.API.V2.ShortCodes.Applications.Request.ListQuery(
                accountSid: accountSid,
                isoCountry: isoCountry,
                status: status,
                friendlyName: friendlyName,
                sid: sid,
                pageSize: pageSize,
                page: page
            )
        )
    }

    public func create(
        friendlyName: String,
        isoCountry: String,
        businessInformation: TwilioNumbersContracts.API.V2.ShortCodes.Applications.Request.Create.BusinessInformation,
        setup: TwilioNumbersContracts.API.V2.ShortCodes.Applications.Request.Create.Setup
    ) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.CreateShortCodeApplicationResponse {
        try await self.contract.v2.shortCodes.applications.create(
            TwilioNumbersContracts.API.V2.ShortCodes.Applications.Request.Create(friendlyName: friendlyName, isoCountry: isoCountry, businessInformation: businessInformation, setup: setup)
        )
    }
}
