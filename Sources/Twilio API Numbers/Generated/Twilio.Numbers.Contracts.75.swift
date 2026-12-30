public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V2.RegulatoryCompliance {
    public struct Bundles: Sendable {
        package let contract: TwilioNumbersContracts.API
    }
}

extension Twilio.Numbers.Path.V2.RegulatoryCompliance {
    public var bundles: Twilio.Numbers.Path.V2.RegulatoryCompliance.Bundles { .init(contract: contract) }
}

extension Twilio.Numbers.Path.V2.RegulatoryCompliance.Bundles {
    public func list(
        status: TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.ListQuery.Status? = nil,
        bundleSids: String? = nil,
        friendlyName: String? = nil,
        regulationSid: String? = nil,
        isoCountry: String? = nil,
        numberType: String? = nil,
        endUserType: TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.ListQuery.EndUserType? = nil,
        hasValidUntilDate: Bool? = nil,
        sortBy: TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.ListQuery.SortBy? = nil,
        sortDirection: TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.ListQuery.SortDirection? = nil,
        validUntilDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        validUntilDate2: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        validUntilDate3: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Numbers.Failure) -> TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Reply.List {
        try await self.contract.v2.regulatoryCompliance.bundles.list(
            TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.ListQuery(
                status: status,
                bundleSids: bundleSids,
                friendlyName: friendlyName,
                regulationSid: regulationSid,
                isoCountry: isoCountry,
                numberType: numberType,
                endUserType: endUserType,
                hasValidUntilDate: hasValidUntilDate,
                sortBy: sortBy,
                sortDirection: sortDirection,
                validUntilDate: validUntilDate,
                validUntilDate2: validUntilDate2,
                validUntilDate3: validUntilDate3,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        )
    }

    public func create(
        friendlyName: String,
        email: String,
        statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        regulationSid: String? = nil,
        isoCountry: String? = nil,
        endUserType: TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.Create.EndUserType? = nil,
        numberType: String? = nil,
        isTest: Bool? = nil
    ) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V2RegulatoryComplianceBundle {
        try await self.contract.v2.regulatoryCompliance.bundles.create(
            TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.Create(
                friendlyName: friendlyName,
                email: email,
                statusCallback: statusCallback,
                regulationSid: regulationSid,
                isoCountry: isoCountry,
                endUserType: endUserType,
                numberType: numberType,
                isTest: isTest
            )
        )
    }
}
