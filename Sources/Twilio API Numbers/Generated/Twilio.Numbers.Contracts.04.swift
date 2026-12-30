import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_API_Numbers_Types

extension TwilioNumbersContracts.API.V1.Porting.PortIn {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PortInRequests: PortInRequests.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: TwilioNumbersContracts.API.V1.Porting.PortIn.PortInRequests.Request.ListQuery
            ) async throws(Twilio.Numbers.Failure) -> TwilioNumbersContracts.API.V1.Porting.PortIn.PortInRequests.Reply.List
        }
    }
}

extension TwilioNumbersContracts.API.V1.Porting.PortIn.PortInRequests: HTTP.Interface {}

extension TwilioNumbersContracts.API.V1.Porting.PortIn.PortInRequests.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Porting/PortIn/PortInRequests"
        HTTP.Query.form(TwilioNumbersContracts.API.V1.Porting.PortIn.PortInRequests.Request.ListQuery.self)
    }
}

extension TwilioNumbersContracts.API.V1.Porting.PortIn.PortInRequests {
    public enum Request {}
}

extension TwilioNumbersContracts.API.V1.Porting.PortIn.PortInRequests.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Token")
        public var token: String?
        @Named("Size")
        public var size: Int32?
        @Named("PortInRequestSid")
        public var portInRequestSid: String?
        @Named("PortInRequestStatus")
        public var portInRequestStatus: String?
        @Named("CreatedBefore")
        public var createdBefore: String?
        @Named("CreatedAfter")
        public var createdAfter: String?

        public init(token: String? = nil, size: Int32? = nil, portInRequestSid: String? = nil, portInRequestStatus: String? = nil, createdBefore: String? = nil, createdAfter: String? = nil) {
            self.token = token
            self.size = size
            self.portInRequestSid = portInRequestSid
            self.portInRequestStatus = portInRequestStatus
            self.createdBefore = createdBefore
            self.createdAfter = createdAfter
        }
    }
}

extension TwilioNumbersContracts.API.V1.Porting.PortIn.PortInRequests {
    public enum Reply {}
}

extension TwilioNumbersContracts.API.V1.Porting.PortIn.PortInRequests.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var portInRequests: [Twilio.Numbers.V1PortInRequestList]?
        public var meta: Twilio.Numbers.V1PortInRequestListMeta?

        public init(portInRequests: [Twilio.Numbers.V1PortInRequestList]? = nil, meta: Twilio.Numbers.V1PortInRequestListMeta? = nil) {
            self.portInRequests = portInRequests
            self.meta = meta
        }
    }
}
