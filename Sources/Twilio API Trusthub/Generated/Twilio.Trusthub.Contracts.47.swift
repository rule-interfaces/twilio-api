public import Coder
public import IETF_RFC_3986
public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1 {
    public struct CustomerProfiles: Sendable {
        package let contract: TwilioTrusthubContracts.API
    }
}

extension Twilio.Trusthub.Path.V1 {
    public var customerProfiles: Twilio.Trusthub.Path.V1.CustomerProfiles { .init(contract: contract) }
}

extension Twilio.Trusthub.Path.V1.CustomerProfiles {
    public func list(
        status: TwilioTrusthubContracts.API.V1.CustomerProfiles.Request.ListQuery.Status? = nil,
        friendlyName: String? = nil,
        policySid: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Trusthub.Failure) -> TwilioTrusthubContracts.API.V1.CustomerProfiles.Reply.List {
        try await self.contract.v1.customerProfiles.list(
            TwilioTrusthubContracts.API.V1.CustomerProfiles.Request.ListQuery(status: status, friendlyName: friendlyName, policySid: policySid, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        friendlyName: String,
        email: String,
        policySid: String,
        statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
    ) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.CustomerProfile {
        try await self.contract.v1.customerProfiles.create(
            TwilioTrusthubContracts.API.V1.CustomerProfiles.Request.Create(friendlyName: friendlyName, email: email, policySid: policySid, statusCallback: statusCallback)
        )
    }
}
