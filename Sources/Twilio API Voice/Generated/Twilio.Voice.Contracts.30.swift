public import Coder
public import IETF_RFC_3339
public import Twilio_API_Voice_Types

extension Twilio.Voice.Path.V1.Archive {
    public struct Call: Sendable {
        package let contract: TwilioVoiceContracts.API
        package let date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        package let sid: String
    }
}

extension Twilio.Voice.Path.V1.Archive {
    public func call(_ sid: String) -> Twilio.Voice.Path.V1.Archive.Call { .init(contract: contract, date: date, sid: sid) }
}

extension Twilio.Voice.Path.V1.Archive.Call {
    public func delete() async throws(Twilio.Voice.Failure) { try await self.contract.v1.archives.calls.delete(date: self.date, sid: self.sid) }
}
