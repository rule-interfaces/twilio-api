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
    public struct SmsCommands: SmsCommands.Interface, Sendable {
        public protocol Interface {
            func list(_ query: TwilioSupersimContracts.API.V1.SmsCommands.Request.ListQuery) async throws(Twilio.Supersim.Failure) -> TwilioSupersimContracts.API.V1.SmsCommands.Reply.List
            func create(_ request: TwilioSupersimContracts.API.V1.SmsCommands.Request.Create) async throws(Twilio.Supersim.Failure) -> Twilio.Supersim.SmsCommand
            func get(sid: String) async throws(Twilio.Supersim.Failure) -> Twilio.Supersim.SmsCommand
        }
    }
}

extension TwilioSupersimContracts.API.V1.SmsCommands: HTTP.Interface {}

extension TwilioSupersimContracts.API.V1.SmsCommands.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/SmsCommands"
        HTTP.Query.form(TwilioSupersimContracts.API.V1.SmsCommands.Request.ListQuery.self)
    }
}

extension TwilioSupersimContracts.API.V1.SmsCommands.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/SmsCommands"
        HTTP.Body.form(TwilioSupersimContracts.API.V1.SmsCommands.Request.Create.self)
    }
}

extension TwilioSupersimContracts.API.V1.SmsCommands.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/SmsCommands"
        \.sid
    }
}

extension TwilioSupersimContracts.API.V1.SmsCommands {
    public enum Request {}
}

extension TwilioSupersimContracts.API.V1.SmsCommands.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Sim")
        public var sim: String?
        @Named("Status")
        public var status: TwilioSupersimContracts.API.V1.SmsCommands.Request.ListQuery.Status?
        @Named("Direction")
        public var direction: TwilioSupersimContracts.API.V1.SmsCommands.Request.ListQuery.Direction?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(
            sim: String? = nil,
            status: TwilioSupersimContracts.API.V1.SmsCommands.Request.ListQuery.Status? = nil,
            direction: TwilioSupersimContracts.API.V1.SmsCommands.Request.ListQuery.Direction? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.sim = sim
            self.status = status
            self.direction = direction
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioSupersimContracts.API.V1.SmsCommands.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("Sim")
        public var sim: String
        @Named("Payload")
        public var payload: String
        @Named("CallbackMethod")
        public var callbackMethod: TwilioSupersimContracts.API.V1.SmsCommands.Request.Create.CallbackMethod?
        @Named("CallbackUrl")
        public var callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            sim: String,
            payload: String,
            callbackMethod: TwilioSupersimContracts.API.V1.SmsCommands.Request.Create.CallbackMethod? = nil,
            callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.sim = sim
            self.payload = payload
            self.callbackMethod = callbackMethod
            self.callbackUrl = callbackUrl
        }
    }
}

extension TwilioSupersimContracts.API.V1.SmsCommands {
    public enum Reply {}
}

extension TwilioSupersimContracts.API.V1.SmsCommands.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var smsCommands: [Twilio.Supersim.SmsCommand]?
        public var meta: TwilioSupersimContracts.API.V1.SmsCommands.Reply.List.Meta?

        public init(smsCommands: [Twilio.Supersim.SmsCommand]? = nil, meta: TwilioSupersimContracts.API.V1.SmsCommands.Reply.List.Meta? = nil) {
            self.smsCommands = smsCommands
            self.meta = meta
        }
    }
}

extension TwilioSupersimContracts.API.V1.SmsCommands.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension TwilioSupersimContracts.API.V1.SmsCommands.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension TwilioSupersimContracts.API.V1.SmsCommands.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queued
        case sent
        case delivered
        case received
        case failed
    }
}

extension TwilioSupersimContracts.API.V1.SmsCommands.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case toSim = "to_sim"
        case fromSim = "from_sim"
    }
}

extension TwilioSupersimContracts.API.V1.SmsCommands.Reply.List {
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

extension TwilioSupersimContracts.API.V1.SmsCommands.Request.Create.CallbackMethod {
    public var description: String { rawValue }
}

extension TwilioSupersimContracts.API.V1.SmsCommands.Request.Create {
    public enum CallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}
