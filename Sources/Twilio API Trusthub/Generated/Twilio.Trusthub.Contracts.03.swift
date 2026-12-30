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
public import Twilio_API_Trusthub_Types

extension TwilioTrusthubContracts.API.V1.ComplianceInquiries.Customers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Initialize: Initialize.Interface, Sendable {
        public protocol Interface {
            func create(_ request: TwilioTrusthubContracts.API.V1.ComplianceInquiries.Customers.Initialize.Request.Create) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.ComplianceInquiry
        }
    }
}

extension TwilioTrusthubContracts.API.V1.ComplianceInquiries.Customers.Initialize: HTTP.Interface {}

extension TwilioTrusthubContracts.API.V1.ComplianceInquiries.Customers.Initialize.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/ComplianceInquiries/Customers/Initialize"
        HTTP.Body.form(TwilioTrusthubContracts.API.V1.ComplianceInquiries.Customers.Initialize.Request.Create.self)
    }
}

extension TwilioTrusthubContracts.API.V1.ComplianceInquiries.Customers.Initialize {
    public enum Request {}
}

extension TwilioTrusthubContracts.API.V1.ComplianceInquiries.Customers.Initialize.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("NotificationEmail")
        public var notificationEmail: String?
        @Named("ThemeSetId")
        public var themeSetId: String?
        @Named("PrimaryProfileSid")
        public var primaryProfileSid: String?

        public init(notificationEmail: String? = nil, themeSetId: String? = nil, primaryProfileSid: String? = nil) {
            self.notificationEmail = notificationEmail
            self.themeSetId = themeSetId
            self.primaryProfileSid = primaryProfileSid
        }
    }
}
