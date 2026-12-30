public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_API_Supersim_Types

extension TwilioSupersimContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IpCommands: IpCommands.Interface, Sendable {
        public protocol Interface {
            func list(_ query: TwilioSupersimContracts.API.V1.IpCommands.Request.ListQuery) async throws(Twilio.Supersim.Failure) -> TwilioSupersimContracts.API.V1.IpCommands.Reply.List
            func create(_ request: TwilioSupersimContracts.API.V1.IpCommands.Request.Create) async throws(Twilio.Supersim.Failure) -> Twilio.Supersim.IpCommand
            func get(sid: String) async throws(Twilio.Supersim.Failure) -> Twilio.Supersim.IpCommand
        }
    }
}

extension TwilioSupersimContracts.API.V1.IpCommands: HTTP.Interface {}

extension TwilioSupersimContracts.API.V1.IpCommands.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/IpCommands"
        HTTP.Query.form(TwilioSupersimContracts.API.V1.IpCommands.Request.ListQuery.self)
    }
}

extension TwilioSupersimContracts.API.V1.IpCommands.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/IpCommands"
        HTTP.Body.form(TwilioSupersimContracts.API.V1.IpCommands.Request.Create.self)
    }
}

extension TwilioSupersimContracts.API.V1.IpCommands.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/IpCommands"
        \.sid
    }
}

extension TwilioSupersimContracts.API.V1.IpCommands {
    public enum Request {}
}

extension TwilioSupersimContracts.API.V1.IpCommands.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Sim")
        public var sim: String?
        @Named("SimIccid")
        public var simIccid: String?
        @Named("Status")
        public var status: TwilioSupersimContracts.API.V1.IpCommands.Request.ListQuery.Status?
        @Named("Direction")
        public var direction: TwilioSupersimContracts.API.V1.IpCommands.Request.ListQuery.Direction?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(
            sim: String? = nil,
            simIccid: String? = nil,
            status: TwilioSupersimContracts.API.V1.IpCommands.Request.ListQuery.Status? = nil,
            direction: TwilioSupersimContracts.API.V1.IpCommands.Request.ListQuery.Direction? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.sim = sim
            self.simIccid = simIccid
            self.status = status
            self.direction = direction
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioSupersimContracts.API.V1.IpCommands.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("Sim")
        public var sim: String
        @Named("Payload")
        public var payload: String
        @Named("DevicePort")
        public var devicePort: Int64
        @Named("PayloadType")
        public var payloadType: TwilioSupersimContracts.API.V1.IpCommands.Request.Create.PayloadType?
        @Named("CallbackUrl")
        public var callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("CallbackMethod")
        public var callbackMethod: TwilioSupersimContracts.API.V1.IpCommands.Request.Create.CallbackMethod?

        public init(
            sim: String,
            payload: String,
            devicePort: Int64,
            payloadType: TwilioSupersimContracts.API.V1.IpCommands.Request.Create.PayloadType? = nil,
            callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            callbackMethod: TwilioSupersimContracts.API.V1.IpCommands.Request.Create.CallbackMethod? = nil
        ) {
            self.sim = sim
            self.payload = payload
            self.devicePort = devicePort
            self.payloadType = payloadType
            self.callbackUrl = callbackUrl
            self.callbackMethod = callbackMethod
        }
    }
}

extension TwilioSupersimContracts.API.V1.IpCommands {
    public enum Reply {}
}

extension TwilioSupersimContracts.API.V1.IpCommands.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var ipCommands: [Twilio.Supersim.IpCommand]?
        public var meta: TwilioSupersimContracts.API.V1.IpCommands.Reply.List.Meta?

        public init(ipCommands: [Twilio.Supersim.IpCommand]? = nil, meta: TwilioSupersimContracts.API.V1.IpCommands.Reply.List.Meta? = nil) {
            self.ipCommands = ipCommands
            self.meta = meta
        }
    }
}

extension TwilioSupersimContracts.API.V1.IpCommands.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension TwilioSupersimContracts.API.V1.IpCommands.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension TwilioSupersimContracts.API.V1.IpCommands.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queued
        case sent
        case received
        case failed
    }
}

extension TwilioSupersimContracts.API.V1.IpCommands.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case toSim = "to_sim"
        case fromSim = "from_sim"
    }
}

extension TwilioSupersimContracts.API.V1.IpCommands.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var firstPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var key: String?
        public var nextPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var page: Int64?
        public var pageSize: Int64?
        public var previousPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            firstPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            key: String? = nil,
            nextPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            previousPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.firstPageUrl = firstPageUrl
            self.key = key
            self.nextPageUrl = nextPageUrl
            self.page = page
            self.pageSize = pageSize
            self.previousPageUrl = previousPageUrl
            self.url = url
        }
    }
}

extension TwilioSupersimContracts.API.V1.IpCommands.Request.Create.PayloadType {
    public var description: String { rawValue }
}

extension TwilioSupersimContracts.API.V1.IpCommands.Request.Create.CallbackMethod {
    public var description: String { rawValue }
}

extension TwilioSupersimContracts.API.V1.IpCommands.Request.Create {
    public enum PayloadType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case text
        case binary
    }
}

extension TwilioSupersimContracts.API.V1.IpCommands.Request.Create {
    public enum CallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}
