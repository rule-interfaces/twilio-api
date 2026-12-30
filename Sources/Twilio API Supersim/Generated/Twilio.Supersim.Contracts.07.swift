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
    public struct Networks: Networks.Interface, Sendable {
        public protocol Interface {
            func get(sid: String) async throws(Twilio.Supersim.Failure) -> Twilio.Supersim.Network
            func list(_ query: TwilioSupersimContracts.API.V1.Networks.Request.ListQuery) async throws(Twilio.Supersim.Failure) -> TwilioSupersimContracts.API.V1.Networks.Reply.List
        }
    }
}

extension TwilioSupersimContracts.API.V1.Networks: HTTP.Interface {}

extension TwilioSupersimContracts.API.V1.Networks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Networks"
        \.sid
    }
}

extension TwilioSupersimContracts.API.V1.Networks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Networks"
        HTTP.Query.form(TwilioSupersimContracts.API.V1.Networks.Request.ListQuery.self)
    }
}

extension TwilioSupersimContracts.API.V1.Networks {
    public enum Request {}
}

extension TwilioSupersimContracts.API.V1.Networks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("IsoCountry")
        public var isoCountry: String?
        @Named("Mcc")
        public var mcc: String?
        @Named("Mnc")
        public var mnc: String?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(isoCountry: String? = nil, mcc: String? = nil, mnc: String? = nil, pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.isoCountry = isoCountry
            self.mcc = mcc
            self.mnc = mnc
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioSupersimContracts.API.V1.Networks {
    public enum Reply {}
}

extension TwilioSupersimContracts.API.V1.Networks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var networks: [Twilio.Supersim.Network]?
        public var meta: TwilioSupersimContracts.API.V1.Networks.Reply.List.Meta?

        public init(networks: [Twilio.Supersim.Network]? = nil, meta: TwilioSupersimContracts.API.V1.Networks.Reply.List.Meta? = nil) {
            self.networks = networks
            self.meta = meta
        }
    }
}

extension TwilioSupersimContracts.API.V1.Networks.Reply.List {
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
