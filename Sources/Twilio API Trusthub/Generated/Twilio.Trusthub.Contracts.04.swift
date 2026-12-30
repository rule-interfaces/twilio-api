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

extension TwilioTrusthubContracts.API.V1.ComplianceInquiries {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Customers: Customers.Interface, Sendable {
        public protocol Interface {
            var initialize: TwilioTrusthubContracts.API.V1.ComplianceInquiries.Customers.Initialize { get }
            func initializeCustomerId(
                customerId: String,
                _ request: TwilioTrusthubContracts.API.V1.ComplianceInquiries.Customers.Request.InitializeCustomerId
            ) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.ComplianceInquiry
        }
    }
}

extension TwilioTrusthubContracts.API.V1.ComplianceInquiries.Customers: HTTP.Interface {}

extension TwilioTrusthubContracts.API.V1.ComplianceInquiries.Customers.InitializeCustomerId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/ComplianceInquiries/Customers"
        \.customerId
        "Initialize"
        HTTP.Body.form(TwilioTrusthubContracts.API.V1.ComplianceInquiries.Customers.Request.InitializeCustomerId.self)
    }
}

extension TwilioTrusthubContracts.API.V1.ComplianceInquiries.Customers {
    public enum Request {}
}

extension TwilioTrusthubContracts.API.V1.ComplianceInquiries.Customers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct InitializeCustomerId: Hashable, Sendable, Form.Coded {
        @Named("PrimaryProfileSid")
        public var primaryProfileSid: String
        @Named("ThemeSetId")
        public var themeSetId: String?

        public init(primaryProfileSid: String, themeSetId: String? = nil) {
            self.primaryProfileSid = primaryProfileSid
            self.themeSetId = themeSetId
        }
    }
}
