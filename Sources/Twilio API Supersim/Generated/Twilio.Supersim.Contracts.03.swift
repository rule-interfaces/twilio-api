public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_API_Supersim_Types

extension TwilioSupersimContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sims: Sims.Interface, Sendable {
        public protocol Interface {
            var billingPeriods: TwilioSupersimContracts.API.V1.Sims.BillingPeriods { get }
            var ipAddresses: TwilioSupersimContracts.API.V1.Sims.IpAddresses { get }
            func list(_ query: TwilioSupersimContracts.API.V1.Sims.Request.ListQuery) async throws(Twilio.Supersim.Failure) -> TwilioSupersimContracts.API.V1.Sims.Reply.List
            func create(_ request: TwilioSupersimContracts.API.V1.Sims.Request.Create) async throws(Twilio.Supersim.Failure) -> Twilio.Supersim.Sim
            func get(simSid: String) async throws(Twilio.Supersim.Failure) -> Twilio.Supersim.Sim
            func update(
                simSid: String,
                _ request: TwilioSupersimContracts.API.V1.Sims.Request.Update
            ) async throws(Twilio.Supersim.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Twilio.Supersim.Sim>
        }
    }
}

extension TwilioSupersimContracts.API.V1.Sims: HTTP.Interface {}

extension TwilioSupersimContracts.API.V1.Sims.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Sims"
        HTTP.Query.form(TwilioSupersimContracts.API.V1.Sims.Request.ListQuery.self)
    }
}

extension TwilioSupersimContracts.API.V1.Sims.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Sims"
        HTTP.Body.form(TwilioSupersimContracts.API.V1.Sims.Request.Create.self)
    }
}

extension TwilioSupersimContracts.API.V1.Sims.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Sims"
        \.simSid
    }
}

extension TwilioSupersimContracts.API.V1.Sims.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Sims"
        \.simSid
        HTTP.Body.form(TwilioSupersimContracts.API.V1.Sims.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Twilio.Supersim.Sim.Codec>>, Twilio.Supersim.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Twilio.Supersim.Sim.coder)), or: Twilio.Supersim.Failure.refusal)
    }
}

extension TwilioSupersimContracts.API.V1.Sims {
    public enum Request {}
}

extension TwilioSupersimContracts.API.V1.Sims.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Status")
        public var status: TwilioSupersimContracts.API.V1.Sims.Request.ListQuery.Status?
        @Named("Fleet")
        public var fleet: String?
        @Named("Iccid")
        public var iccid: String?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(
            status: TwilioSupersimContracts.API.V1.Sims.Request.ListQuery.Status? = nil,
            fleet: String? = nil,
            iccid: String? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.status = status
            self.fleet = fleet
            self.iccid = iccid
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioSupersimContracts.API.V1.Sims.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("Iccid")
        public var iccid: String
        @Named("RegistrationCode")
        public var registrationCode: String

        public init(iccid: String, registrationCode: String) {
            self.iccid = iccid
            self.registrationCode = registrationCode
        }
    }
}

extension TwilioSupersimContracts.API.V1.Sims.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("UniqueName")
        public var uniqueName: String?
        @Named("Status")
        public var status: TwilioSupersimContracts.API.V1.Sims.Request.Update.Status?
        @Named("Fleet")
        public var fleet: String?
        @Named("CallbackUrl")
        public var callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("CallbackMethod")
        public var callbackMethod: TwilioSupersimContracts.API.V1.Sims.Request.Update.CallbackMethod?
        @Named("AccountSid")
        public var accountSid: String?

        public init(
            uniqueName: String? = nil,
            status: TwilioSupersimContracts.API.V1.Sims.Request.Update.Status? = nil,
            fleet: String? = nil,
            callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            callbackMethod: TwilioSupersimContracts.API.V1.Sims.Request.Update.CallbackMethod? = nil,
            accountSid: String? = nil
        ) {
            self.uniqueName = uniqueName
            self.status = status
            self.fleet = fleet
            self.callbackUrl = callbackUrl
            self.callbackMethod = callbackMethod
            self.accountSid = accountSid
        }
    }
}

extension TwilioSupersimContracts.API.V1.Sims {
    public enum Reply {}
}

extension TwilioSupersimContracts.API.V1.Sims.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var sims: [Twilio.Supersim.Sim]?
        public var meta: TwilioSupersimContracts.API.V1.Sims.Reply.List.Meta?

        public init(sims: [Twilio.Supersim.Sim]? = nil, meta: TwilioSupersimContracts.API.V1.Sims.Reply.List.Meta? = nil) {
            self.sims = sims
            self.meta = meta
        }
    }
}

extension TwilioSupersimContracts.API.V1.Sims.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension TwilioSupersimContracts.API.V1.Sims.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case new
        case ready
        case active
        case inactive
        case scheduled
    }
}

extension TwilioSupersimContracts.API.V1.Sims.Reply.List {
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

extension TwilioSupersimContracts.API.V1.Sims.Request.Update.Status {
    public var description: String { rawValue }
}

extension TwilioSupersimContracts.API.V1.Sims.Request.Update.CallbackMethod {
    public var description: String { rawValue }
}

extension TwilioSupersimContracts.API.V1.Sims.Request.Update {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ready
        case active
        case inactive
    }
}

extension TwilioSupersimContracts.API.V1.Sims.Request.Update {
    public enum CallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}
