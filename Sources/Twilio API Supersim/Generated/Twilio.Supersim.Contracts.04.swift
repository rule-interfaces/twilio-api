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
    public struct ESimProfiles: ESimProfiles.Interface, Sendable {
        public protocol Interface {
            func list(_ query: TwilioSupersimContracts.API.V1.ESimProfiles.Request.ListQuery) async throws(Twilio.Supersim.Failure) -> TwilioSupersimContracts.API.V1.ESimProfiles.Reply.List
            func create(_ request: TwilioSupersimContracts.API.V1.ESimProfiles.Request.Create) async throws(Twilio.Supersim.Failure) -> Twilio.Supersim.EsimProfile
            func get(sid: String) async throws(Twilio.Supersim.Failure) -> Twilio.Supersim.EsimProfile
        }
    }
}

extension TwilioSupersimContracts.API.V1.ESimProfiles: HTTP.Interface {}

extension TwilioSupersimContracts.API.V1.ESimProfiles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/ESimProfiles"
        HTTP.Query.form(TwilioSupersimContracts.API.V1.ESimProfiles.Request.ListQuery.self)
    }
}

extension TwilioSupersimContracts.API.V1.ESimProfiles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/ESimProfiles"
        HTTP.Body.form(TwilioSupersimContracts.API.V1.ESimProfiles.Request.Create.self)
    }
}

extension TwilioSupersimContracts.API.V1.ESimProfiles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/ESimProfiles"
        \.sid
    }
}

extension TwilioSupersimContracts.API.V1.ESimProfiles {
    public enum Request {}
}

extension TwilioSupersimContracts.API.V1.ESimProfiles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Eid")
        public var eid: String?
        @Named("SimSid")
        public var simSid: String?
        @Named("Status")
        public var status: TwilioSupersimContracts.API.V1.ESimProfiles.Request.ListQuery.Status?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(
            eid: String? = nil,
            simSid: String? = nil,
            status: TwilioSupersimContracts.API.V1.ESimProfiles.Request.ListQuery.Status? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.eid = eid
            self.simSid = simSid
            self.status = status
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioSupersimContracts.API.V1.ESimProfiles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("CallbackUrl")
        public var callbackUrl: String?
        @Named("CallbackMethod")
        public var callbackMethod: TwilioSupersimContracts.API.V1.ESimProfiles.Request.Create.CallbackMethod?
        @Named("GenerateMatchingId")
        public var generateMatchingId: Bool?
        @Named("Eid")
        public var eid: String?

        public init(callbackUrl: String? = nil, callbackMethod: TwilioSupersimContracts.API.V1.ESimProfiles.Request.Create.CallbackMethod? = nil, generateMatchingId: Bool? = nil, eid: String? = nil) {
            self.callbackUrl = callbackUrl
            self.callbackMethod = callbackMethod
            self.generateMatchingId = generateMatchingId
            self.eid = eid
        }
    }
}

extension TwilioSupersimContracts.API.V1.ESimProfiles {
    public enum Reply {}
}

extension TwilioSupersimContracts.API.V1.ESimProfiles.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var esimProfiles: [Twilio.Supersim.EsimProfile]?
        public var meta: TwilioSupersimContracts.API.V1.ESimProfiles.Reply.List.Meta?

        public init(esimProfiles: [Twilio.Supersim.EsimProfile]? = nil, meta: TwilioSupersimContracts.API.V1.ESimProfiles.Reply.List.Meta? = nil) {
            self.esimProfiles = esimProfiles
            self.meta = meta
        }
    }
}

extension TwilioSupersimContracts.API.V1.ESimProfiles.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension TwilioSupersimContracts.API.V1.ESimProfiles.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case new
        case reserving
        case available
        case downloaded
        case installed
        case failed
    }
}

extension TwilioSupersimContracts.API.V1.ESimProfiles.Reply.List {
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

extension TwilioSupersimContracts.API.V1.ESimProfiles.Request.Create.CallbackMethod {
    public var description: String { rawValue }
}

extension TwilioSupersimContracts.API.V1.ESimProfiles.Request.Create {
    public enum CallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}
