public import Coder
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Twilio_API_Numbers_Types

extension TwilioNumbersContracts.API.V1.Porting {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PortIn: PortIn.Interface, Sendable {
        public protocol Interface {
            var portInRequests: TwilioNumbersContracts.API.V1.Porting.PortIn.PortInRequests { get }
            var phoneNumber: TwilioNumbersContracts.API.V1.Porting.PortIn.PhoneNumber { get }
            func create(_ request: TwilioNumbersContracts.API.V1.Porting.PortIn.Request.Create) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V1PortingPortIn
            func get(portInRequestSid: String) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V1PortingPortIn
            func delete(portInRequestSid: String) async throws(Twilio.Numbers.Failure)
        }
    }
}

extension TwilioNumbersContracts.API.V1.Porting.PortIn: HTTP.Interface {}

extension TwilioNumbersContracts.API.V1.Porting.PortIn.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Porting/PortIn"
        HTTP.Body.json(TwilioNumbersContracts.API.V1.Porting.PortIn.Request.Create.self)
    }
}

extension TwilioNumbersContracts.API.V1.Porting.PortIn.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/Porting/PortIn/PortInRequests")
        "v1/Porting/PortIn"
        \.portInRequestSid
    }
}

extension TwilioNumbersContracts.API.V1.Porting.PortIn.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Porting/PortIn"
        \.portInRequestSid
    }
}

extension TwilioNumbersContracts.API.V1.Porting.PortIn {
    public enum Request {}
}

extension TwilioNumbersContracts.API.V1.Porting.PortIn.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var accountSid: String
        public var documents: [String]
        public var losingCarrierInformation: Twilio.Numbers.V1PortingLosingCarrierInformation
        public var phoneNumbers: [TwilioNumbersContracts.API.V1.Porting.PortIn.Request.Create.PhoneNumbers]?
        public var notificationEmails: [String]?
        public var targetPortInDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var targetPortInTimeRangeStart: String?
        public var targetPortInTimeRangeEnd: String?
        public var bundleSid: String?
        public var portabilityAdvanceCarrier: String?
        public var autoCancelApprovalNumbers: String?

        public init(
            accountSid: String,
            documents: [String],
            losingCarrierInformation: Twilio.Numbers.V1PortingLosingCarrierInformation,
            phoneNumbers: [TwilioNumbersContracts.API.V1.Porting.PortIn.Request.Create.PhoneNumbers]? = nil,
            notificationEmails: [String]? = nil,
            targetPortInDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            targetPortInTimeRangeStart: String? = nil,
            targetPortInTimeRangeEnd: String? = nil,
            bundleSid: String? = nil,
            portabilityAdvanceCarrier: String? = nil,
            autoCancelApprovalNumbers: String? = nil
        ) {
            self.accountSid = accountSid
            self.documents = documents
            self.losingCarrierInformation = losingCarrierInformation
            self.phoneNumbers = phoneNumbers
            self.notificationEmails = notificationEmails
            self.targetPortInDate = targetPortInDate
            self.targetPortInTimeRangeStart = targetPortInTimeRangeStart
            self.targetPortInTimeRangeEnd = targetPortInTimeRangeEnd
            self.bundleSid = bundleSid
            self.portabilityAdvanceCarrier = portabilityAdvanceCarrier
            self.autoCancelApprovalNumbers = autoCancelApprovalNumbers
        }
    }
}

extension TwilioNumbersContracts.API.V1.Porting.PortIn.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PhoneNumbers: Hashable, Sendable, JSON.Coded {
        public var phoneNumber: String
        public var pin: String?

        public init(phoneNumber: String, pin: String? = nil) {
            self.phoneNumber = phoneNumber
            self.pin = pin
        }
    }
}
