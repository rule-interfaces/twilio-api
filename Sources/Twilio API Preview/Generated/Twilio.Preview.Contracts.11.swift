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
public import Twilio_API_Preview_Types

extension TwilioPreviewContracts.API.Wireless {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RatePlans: RatePlans.Interface, Sendable {
        public protocol Interface {
            func list(_ query: TwilioPreviewContracts.API.Wireless.RatePlans.Request.ListQuery) async throws(Twilio.Preview.Failure) -> TwilioPreviewContracts.API.Wireless.RatePlans.Reply.List
            func create(_ request: TwilioPreviewContracts.API.Wireless.RatePlans.Request.Create) async throws(Twilio.Preview.Failure) -> Twilio.Preview.WirelessRatePlan
            func get(sid: String) async throws(Twilio.Preview.Failure) -> Twilio.Preview.WirelessRatePlan
            func update(sid: String, _ request: TwilioPreviewContracts.API.Wireless.RatePlans.Request.Update) async throws(Twilio.Preview.Failure) -> Twilio.Preview.WirelessRatePlan
            func delete(sid: String) async throws(Twilio.Preview.Failure)
        }
    }
}

extension TwilioPreviewContracts.API.Wireless.RatePlans: HTTP.Interface {}

extension TwilioPreviewContracts.API.Wireless.RatePlans.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "wireless/RatePlans"
        HTTP.Query.form(TwilioPreviewContracts.API.Wireless.RatePlans.Request.ListQuery.self)
    }
}

extension TwilioPreviewContracts.API.Wireless.RatePlans.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "wireless/RatePlans"
        HTTP.Body.form(TwilioPreviewContracts.API.Wireless.RatePlans.Request.Create.self)
    }
}

extension TwilioPreviewContracts.API.Wireless.RatePlans.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "wireless/RatePlans"
        \.sid
    }
}

extension TwilioPreviewContracts.API.Wireless.RatePlans.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "wireless/RatePlans"
        \.sid
        HTTP.Body.form(TwilioPreviewContracts.API.Wireless.RatePlans.Request.Update.self)
    }
}

extension TwilioPreviewContracts.API.Wireless.RatePlans.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "wireless/RatePlans"
        \.sid
    }
}

extension TwilioPreviewContracts.API.Wireless.RatePlans {
    public enum Request {}
}

extension TwilioPreviewContracts.API.Wireless.RatePlans.Request {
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

extension TwilioPreviewContracts.API.Wireless.RatePlans.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("UniqueName")
        public var uniqueName: String?
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("DataEnabled")
        public var dataEnabled: Bool?
        @Named("DataLimit")
        public var dataLimit: Int64?
        @Named("DataMetering")
        public var dataMetering: String?
        @Named("MessagingEnabled")
        public var messagingEnabled: Bool?
        @Named("VoiceEnabled")
        public var voiceEnabled: Bool?
        @Named("CommandsEnabled")
        public var commandsEnabled: Bool?
        @Named("NationalRoamingEnabled")
        public var nationalRoamingEnabled: Bool?
        @Named("InternationalRoaming")
        public var internationalRoaming: [String]?

        public init(
            uniqueName: String? = nil,
            friendlyName: String? = nil,
            dataEnabled: Bool? = nil,
            dataLimit: Int64? = nil,
            dataMetering: String? = nil,
            messagingEnabled: Bool? = nil,
            voiceEnabled: Bool? = nil,
            commandsEnabled: Bool? = nil,
            nationalRoamingEnabled: Bool? = nil,
            internationalRoaming: [String]? = nil
        ) {
            self.uniqueName = uniqueName
            self.friendlyName = friendlyName
            self.dataEnabled = dataEnabled
            self.dataLimit = dataLimit
            self.dataMetering = dataMetering
            self.messagingEnabled = messagingEnabled
            self.voiceEnabled = voiceEnabled
            self.commandsEnabled = commandsEnabled
            self.nationalRoamingEnabled = nationalRoamingEnabled
            self.internationalRoaming = internationalRoaming
        }
    }
}

extension TwilioPreviewContracts.API.Wireless.RatePlans.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("UniqueName")
        public var uniqueName: String?
        @Named("FriendlyName")
        public var friendlyName: String?

        public init(uniqueName: String? = nil, friendlyName: String? = nil) {
            self.uniqueName = uniqueName
            self.friendlyName = friendlyName
        }
    }
}

extension TwilioPreviewContracts.API.Wireless.RatePlans {
    public enum Reply {}
}

extension TwilioPreviewContracts.API.Wireless.RatePlans.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var ratePlans: [Twilio.Preview.WirelessRatePlan]?
        public var meta: TwilioPreviewContracts.API.Wireless.RatePlans.Reply.List.Meta?

        public init(ratePlans: [Twilio.Preview.WirelessRatePlan]? = nil, meta: TwilioPreviewContracts.API.Wireless.RatePlans.Reply.List.Meta? = nil) {
            self.ratePlans = ratePlans
            self.meta = meta
        }
    }
}

extension TwilioPreviewContracts.API.Wireless.RatePlans.Reply.List {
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
