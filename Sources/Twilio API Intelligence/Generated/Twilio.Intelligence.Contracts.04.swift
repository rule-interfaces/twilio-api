import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_API_Intelligence_Types

extension TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Encrypted: Encrypted.Interface, Sendable {
        public protocol Interface {
            func get(
                transcriptSid: String,
                _ query: TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Encrypted.Request.GetQuery
            ) async throws(Twilio.Intelligence.Failure) -> Twilio.Intelligence.TranscriptEncryptedOperatorResults
        }
    }
}

extension TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Encrypted: HTTP.Interface {}

extension TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Encrypted.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Transcripts"
        \.transcriptSid
        "OperatorResults/Encrypted"
        HTTP.Query.form(TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Encrypted.Request.GetQuery.self)
    }
}

extension TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Encrypted {
    public enum Request {}
}

extension TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Encrypted.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("Redacted")
        public var redacted: Bool?

        public init(redacted: Bool? = nil) {
            self.redacted = redacted
        }
    }
}
