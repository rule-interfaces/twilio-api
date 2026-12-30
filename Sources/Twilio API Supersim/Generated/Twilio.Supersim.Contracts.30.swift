public import Coder
public import IETF_RFC_3986
public import Twilio_API_Supersim_Types

extension Twilio.Supersim.Path.V1 {
    public struct Fleet: Sendable {
        package let contract: TwilioSupersimContracts.API
        package let sid: String
    }
}

extension Twilio.Supersim.Path.V1 {
    public func fleet(_ sid: String) -> Twilio.Supersim.Path.V1.Fleet { .init(contract: contract, sid: sid) }
}

extension Twilio.Supersim.Path.V1.Fleet {
    public func get() async throws(Twilio.Supersim.Failure) -> Twilio.Supersim.Fleet { try await self.contract.v1.fleets.get(sid: self.sid) }

    public func update(
        uniqueName: String? = nil,
        networkAccessProfile: String? = nil,
        ipCommandsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        ipCommandsMethod: TwilioSupersimContracts.API.V1.Fleets.Request.Update.IpCommandsMethod? = nil,
        smsCommandsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        smsCommandsMethod: TwilioSupersimContracts.API.V1.Fleets.Request.Update.SmsCommandsMethod? = nil,
        dataLimit: Int64? = nil
    ) async throws(Twilio.Supersim.Failure) -> Twilio.Supersim.Fleet {
        try await self.contract.v1.fleets.update(
            sid: self.sid,
            TwilioSupersimContracts.API.V1.Fleets.Request.Update(
                uniqueName: uniqueName,
                networkAccessProfile: networkAccessProfile,
                ipCommandsUrl: ipCommandsUrl,
                ipCommandsMethod: ipCommandsMethod,
                smsCommandsUrl: smsCommandsUrl,
                smsCommandsMethod: smsCommandsMethod,
                dataLimit: dataLimit
            )
        )
    }
}
