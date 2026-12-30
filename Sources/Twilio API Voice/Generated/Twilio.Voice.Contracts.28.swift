public import Coder
public import IETF_RFC_3339
public import Twilio_API_Voice_Types

extension Twilio.Voice.Path.V1 {
    public struct Archive: Sendable {
        package let contract: TwilioVoiceContracts.API
        package let date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
    }
}

extension Twilio.Voice.Path.V1 {
    public func archive(_ date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>) -> Twilio.Voice.Path.V1.Archive { .init(contract: contract, date: date) }
}
