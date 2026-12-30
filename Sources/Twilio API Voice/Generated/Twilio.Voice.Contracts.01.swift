public import Coder
import Form_IETF_RFC_3339
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import Twilio_API_Voice_Types

extension TwilioVoiceContracts.API.V1.Archives {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Calls: Calls.Interface, Sendable {
        public protocol Interface {
            func delete(date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>, sid: String) async throws(Twilio.Voice.Failure)
        }
    }
}

extension TwilioVoiceContracts.API.V1.Archives.Calls: HTTP.Interface {}

extension TwilioVoiceContracts.API.V1.Archives.Calls.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Archives"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`3339`.FullDate>.self)
        "Calls"
        \.sid
    }
}
