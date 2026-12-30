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
public import Twilio_API_Messaging_Types

extension TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usecases: Usecases.Interface, Sendable {
        public protocol Interface {
            func get(
                serviceSid: String,
                _ query: TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Usecases.Request.GetQuery
            ) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1ServiceUsAppToPersonUsecase
        }
    }
}

extension TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Usecases: HTTP.Interface {}

extension TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Usecases.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "Compliance/Usa2p/Usecases"
        HTTP.Query.form(TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Usecases.Request.GetQuery.self)
    }
}

extension TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Usecases {
    public enum Request {}
}

extension TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Usecases.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("BrandRegistrationSid")
        public var brandRegistrationSid: String?

        public init(brandRegistrationSid: String? = nil) {
            self.brandRegistrationSid = brandRegistrationSid
        }
    }
}
