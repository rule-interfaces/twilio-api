public import Coder
import Coder_Macros
public import Email
import Email_JSON
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_API_Numbers_Types

extension TwilioNumbersContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SenderIdRegistrations: SenderIdRegistrations.Interface, Sendable {
        public protocol Interface {
            func create(_ request: TwilioNumbersContracts.API.V1.SenderIdRegistrations.Request.Create) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V1CreateEmbeddedRegistrationResponse
            func createEmbeddedSession(
                bundleSid: String,
                _ request: TwilioNumbersContracts.API.V1.SenderIdRegistrations.Request.CreateEmbeddedSession
            ) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V1CreateEmbeddedSessionResponse
        }
    }
}

extension TwilioNumbersContracts.API.V1.SenderIdRegistrations: HTTP.Interface {}

extension TwilioNumbersContracts.API.V1.SenderIdRegistrations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/SenderIdRegistrations"
        HTTP.Body.json(TwilioNumbersContracts.API.V1.SenderIdRegistrations.Request.Create.self)
    }
}

extension TwilioNumbersContracts.API.V1.SenderIdRegistrations.CreateEmbeddedSession: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/SenderIdRegistrations"
        \.bundleSid
        "EmbeddedSessions"
        HTTP.Body.json(TwilioNumbersContracts.API.V1.SenderIdRegistrations.Request.CreateEmbeddedSession.self)
    }
}

extension TwilioNumbersContracts.API.V1.SenderIdRegistrations {
    public enum Request {}
}

extension TwilioNumbersContracts.API.V1.SenderIdRegistrations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("regulationId")
        public var regulationId: String
        @Named("regulationVersion")
        public var regulationVersion: Int64
        @Named("friendlyName")
        public var friendlyName: String
        public var data: JSON
        @Named("statusNotificationEmail")
        public var statusNotificationEmail: Coder::Coder.Text<Email::Email.Address>?
        @Named("statusCallbackUrl")
        public var statusCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var comments: String?
        @Named("themeSetId")
        public var themeSetId: String?

        public init(
            regulationId: String,
            regulationVersion: Int64,
            friendlyName: String,
            data: JSON,
            statusNotificationEmail: Coder::Coder.Text<Email::Email.Address>? = nil,
            statusCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            comments: String? = nil,
            themeSetId: String? = nil
        ) {
            self.regulationId = regulationId
            self.regulationVersion = regulationVersion
            self.friendlyName = friendlyName
            self.data = data
            self.statusNotificationEmail = statusNotificationEmail
            self.statusCallbackUrl = statusCallbackUrl
            self.comments = comments
            self.themeSetId = themeSetId
        }
    }
}

extension TwilioNumbersContracts.API.V1.SenderIdRegistrations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateEmbeddedSession: Hashable, Sendable, JSON.Coded {
        @Named("themeSetId")
        public var themeSetId: String?

        public init(themeSetId: String? = nil) {
            self.themeSetId = themeSetId
        }
    }
}
