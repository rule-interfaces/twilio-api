public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339
public import Twilio_API_Verify_Types

extension TwilioVerifyContracts.API.V2.Attempts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            func get(_ query: TwilioVerifyContracts.API.V2.Attempts.Summary.Request.GetQuery) async throws(Twilio.Verify.Failure) -> Twilio.Verify.VerificationAttemptsSummary
        }
    }
}

extension TwilioVerifyContracts.API.V2.Attempts.Summary: HTTP.Interface {}

extension TwilioVerifyContracts.API.V2.Attempts.Summary.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Attempts/Summary"
        HTTP.Query.form(TwilioVerifyContracts.API.V2.Attempts.Summary.Request.GetQuery.self)
    }
}

extension TwilioVerifyContracts.API.V2.Attempts.Summary {
    public enum Request {}
}

extension TwilioVerifyContracts.API.V2.Attempts.Summary.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("VerifyServiceSid")
        public var verifyServiceSid: String?
        @Named("DateCreatedAfter")
        public var dateCreatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("DateCreatedBefore")
        public var dateCreatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("Country")
        public var country: String?
        @Named("Channel")
        public var channel: TwilioVerifyContracts.API.V2.Attempts.Summary.Request.GetQuery.Channel?
        @Named("DestinationPrefix")
        public var destinationPrefix: String?

        public init(
            verifyServiceSid: String? = nil,
            dateCreatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateCreatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            country: String? = nil,
            channel: TwilioVerifyContracts.API.V2.Attempts.Summary.Request.GetQuery.Channel? = nil,
            destinationPrefix: String? = nil
        ) {
            self.verifyServiceSid = verifyServiceSid
            self.dateCreatedAfter = dateCreatedAfter
            self.dateCreatedBefore = dateCreatedBefore
            self.country = country
            self.channel = channel
            self.destinationPrefix = destinationPrefix
        }
    }
}

extension TwilioVerifyContracts.API.V2.Attempts.Summary.Request.GetQuery.Channel {
    public var description: String { rawValue }
}

extension TwilioVerifyContracts.API.V2.Attempts.Summary.Request.GetQuery {
    public enum Channel: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case sms
        case call
        case email
        case whatsapp
        case rbm
    }
}
