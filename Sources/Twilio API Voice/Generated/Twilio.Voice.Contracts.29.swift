public import Coder
public import IETF_RFC_3339
public import Twilio_API_Voice_Types

extension Twilio.Voice.Path.V1.Archive {
    public struct Calls: Sendable {
        package let contract: TwilioVoiceContracts.API
        package let date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
    }
}

extension Twilio.Voice.Path.V1.Archive {
    public var calls: Twilio.Voice.Path.V1.Archive.Calls { .init(contract: contract, date: date) }
}
