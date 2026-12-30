public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V1.Porting.PortIn {
    public struct PortInRequests: Sendable {
        package let contract: TwilioNumbersContracts.API
    }
}

extension Twilio.Numbers.Path.V1.Porting.PortIn {
    public var portInRequests: Twilio.Numbers.Path.V1.Porting.PortIn.PortInRequests { .init(contract: contract) }
}

extension Twilio.Numbers.Path.V1.Porting.PortIn.PortInRequests {
    public func list(
        token: String? = nil,
        size: Int32? = nil,
        portInRequestSid: String? = nil,
        portInRequestStatus: String? = nil,
        createdBefore: String? = nil,
        createdAfter: String? = nil
    ) async throws(Twilio.Numbers.Failure) -> TwilioNumbersContracts.API.V1.Porting.PortIn.PortInRequests.Reply.List {
        try await self.contract.v1.porting.portIn.portInRequests.list(
            TwilioNumbersContracts.API.V1.Porting.PortIn.PortInRequests.Request.ListQuery(
                token: token,
                size: size,
                portInRequestSid: portInRequestSid,
                portInRequestStatus: portInRequestStatus,
                createdBefore: createdBefore,
                createdAfter: createdAfter
            )
        )
    }
}
