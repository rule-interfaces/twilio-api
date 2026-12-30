public import Coder
public import IETF_RFC_3986
public import Twilio_API_Trunking_Types

extension Twilio.Trunking.Path.V1 {
    public struct Trunks: Sendable {
        package let contract: TwilioTrunkingContracts.API
    }
}

extension Twilio.Trunking.Path.V1 {
    public var trunks: Twilio.Trunking.Path.V1.Trunks { .init(contract: contract) }
}

extension Twilio.Trunking.Path.V1.Trunks {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Trunking.Failure) -> TwilioTrunkingContracts.API.V1.Trunks.Reply.List {
        try await self.contract.v1.trunks.list(TwilioTrunkingContracts.API.V1.Trunks.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(
        friendlyName: String? = nil,
        domainName: String? = nil,
        disasterRecoveryUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        disasterRecoveryMethod: TwilioTrunkingContracts.API.V1.Trunks.Request.Create.DisasterRecoveryMethod? = nil,
        transferMode: TwilioTrunkingContracts.API.V1.Trunks.Request.Create.TransferMode? = nil,
        secure: Bool? = nil,
        cnamLookupEnabled: Bool? = nil,
        transferCallerId: TwilioTrunkingContracts.API.V1.Trunks.Request.Create.TransferCallerId? = nil
    ) async throws(Twilio.Trunking.Failure) -> Twilio.Trunking.Trunk {
        try await self.contract.v1.trunks.create(
            TwilioTrunkingContracts.API.V1.Trunks.Request.Create(
                friendlyName: friendlyName,
                domainName: domainName,
                disasterRecoveryUrl: disasterRecoveryUrl,
                disasterRecoveryMethod: disasterRecoveryMethod,
                transferMode: transferMode,
                secure: secure,
                cnamLookupEnabled: cnamLookupEnabled,
                transferCallerId: transferCallerId
            )
        )
    }
}
