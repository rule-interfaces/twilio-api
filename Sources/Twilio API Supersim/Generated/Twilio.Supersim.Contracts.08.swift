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

extension TwilioSupersimContracts.API.V1.NetworkAccessProfiles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Networks: Networks.Interface, Sendable {
        public protocol Interface {
            func list(
                networkAccessProfileSid: String,
                _ query: TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Networks.Request.ListQuery
            ) async throws(Twilio.Supersim.Failure) -> TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Networks.Reply.List
            func create(
                networkAccessProfileSid: String,
                _ request: TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Networks.Request.Create
            ) async throws(Twilio.Supersim.Failure) -> Twilio.Supersim.NetworkAccessProfileNetwork
            func get(networkAccessProfileSid: String, sid: String) async throws(Twilio.Supersim.Failure) -> Twilio.Supersim.NetworkAccessProfileNetwork
            func delete(networkAccessProfileSid: String, sid: String) async throws(Twilio.Supersim.Failure)
        }
    }
}

extension TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Networks: HTTP.Interface {}

extension TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Networks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/NetworkAccessProfiles"
        \.networkAccessProfileSid
        "Networks"
        HTTP.Query.form(TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Networks.Request.ListQuery.self)
    }
}

extension TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Networks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/NetworkAccessProfiles"
        \.networkAccessProfileSid
        "Networks"
        HTTP.Body.form(TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Networks.Request.Create.self)
    }
}

extension TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Networks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/NetworkAccessProfiles"
        \.networkAccessProfileSid
        "Networks"
        \.sid
    }
}

extension TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Networks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/NetworkAccessProfiles"
        \.networkAccessProfileSid
        "Networks"
        \.sid
    }
}

extension TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Networks {
    public enum Request {}
}

extension TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Networks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Networks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("Network")
        public var network: String

        public init(network: String) {
            self.network = network
        }
    }
}

extension TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Networks {
    public enum Reply {}
}

extension TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Networks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var networks: [Twilio.Supersim.NetworkAccessProfileNetwork]?
        public var meta: TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Networks.Reply.List.Meta?

        public init(networks: [Twilio.Supersim.NetworkAccessProfileNetwork]? = nil, meta: TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Networks.Reply.List.Meta? = nil) {
            self.networks = networks
            self.meta = meta
        }
    }
}

extension TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Networks.Reply.List {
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
