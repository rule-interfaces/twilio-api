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
public import Twilio_API_Trunking_Types

extension TwilioTrunkingContracts.API.V1.Trunks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OriginationUrls: OriginationUrls.Interface, Sendable {
        public protocol Interface {
            func get(trunkSid: String, sid: String) async throws(Twilio.Trunking.Failure) -> Twilio.Trunking.TrunkOriginationUrl
            func update(
                trunkSid: String,
                sid: String,
                _ request: TwilioTrunkingContracts.API.V1.Trunks.OriginationUrls.Request.Update
            ) async throws(Twilio.Trunking.Failure) -> Twilio.Trunking.TrunkOriginationUrl
            func delete(trunkSid: String, sid: String) async throws(Twilio.Trunking.Failure)
            func list(
                trunkSid: String,
                _ query: TwilioTrunkingContracts.API.V1.Trunks.OriginationUrls.Request.ListQuery
            ) async throws(Twilio.Trunking.Failure) -> TwilioTrunkingContracts.API.V1.Trunks.OriginationUrls.Reply.List
            func create(trunkSid: String, _ request: TwilioTrunkingContracts.API.V1.Trunks.OriginationUrls.Request.Create) async throws(Twilio.Trunking.Failure) -> Twilio.Trunking.TrunkOriginationUrl
        }
    }
}

extension TwilioTrunkingContracts.API.V1.Trunks.OriginationUrls: HTTP.Interface {}

extension TwilioTrunkingContracts.API.V1.Trunks.OriginationUrls.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Trunks"
        \.trunkSid
        "OriginationUrls"
        \.sid
    }
}

extension TwilioTrunkingContracts.API.V1.Trunks.OriginationUrls.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Trunks"
        \.trunkSid
        "OriginationUrls"
        \.sid
        HTTP.Body.form(TwilioTrunkingContracts.API.V1.Trunks.OriginationUrls.Request.Update.self)
    }
}

extension TwilioTrunkingContracts.API.V1.Trunks.OriginationUrls.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Trunks"
        \.trunkSid
        "OriginationUrls"
        \.sid
    }
}

extension TwilioTrunkingContracts.API.V1.Trunks.OriginationUrls.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Trunks"
        \.trunkSid
        "OriginationUrls"
        HTTP.Query.form(TwilioTrunkingContracts.API.V1.Trunks.OriginationUrls.Request.ListQuery.self)
    }
}

extension TwilioTrunkingContracts.API.V1.Trunks.OriginationUrls.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Trunks"
        \.trunkSid
        "OriginationUrls"
        HTTP.Body.form(TwilioTrunkingContracts.API.V1.Trunks.OriginationUrls.Request.Create.self)
    }
}

extension TwilioTrunkingContracts.API.V1.Trunks.OriginationUrls {
    public enum Request {}
}

extension TwilioTrunkingContracts.API.V1.Trunks.OriginationUrls.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Weight")
        public var weight: Int64?
        @Named("Priority")
        public var priority: Int64?
        @Named("Enabled")
        public var enabled: Bool?
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("SipUrl")
        public var sipUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(weight: Int64? = nil, priority: Int64? = nil, enabled: Bool? = nil, friendlyName: String? = nil, sipUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.weight = weight
            self.priority = priority
            self.enabled = enabled
            self.friendlyName = friendlyName
            self.sipUrl = sipUrl
        }
    }
}

extension TwilioTrunkingContracts.API.V1.Trunks.OriginationUrls.Request {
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

extension TwilioTrunkingContracts.API.V1.Trunks.OriginationUrls.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("Weight")
        public var weight: Int64
        @Named("Priority")
        public var priority: Int64
        @Named("Enabled")
        public var enabled: Bool
        @Named("FriendlyName")
        public var friendlyName: String
        @Named("SipUrl")
        public var sipUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(weight: Int64, priority: Int64, enabled: Bool, friendlyName: String, sipUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.weight = weight
            self.priority = priority
            self.enabled = enabled
            self.friendlyName = friendlyName
            self.sipUrl = sipUrl
        }
    }
}

extension TwilioTrunkingContracts.API.V1.Trunks.OriginationUrls {
    public enum Reply {}
}

extension TwilioTrunkingContracts.API.V1.Trunks.OriginationUrls.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var originationUrls: [Twilio.Trunking.TrunkOriginationUrl]?
        public var meta: TwilioTrunkingContracts.API.V1.Trunks.OriginationUrls.Reply.List.Meta?

        public init(originationUrls: [Twilio.Trunking.TrunkOriginationUrl]? = nil, meta: TwilioTrunkingContracts.API.V1.Trunks.OriginationUrls.Reply.List.Meta? = nil) {
            self.originationUrls = originationUrls
            self.meta = meta
        }
    }
}

extension TwilioTrunkingContracts.API.V1.Trunks.OriginationUrls.Reply.List {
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
