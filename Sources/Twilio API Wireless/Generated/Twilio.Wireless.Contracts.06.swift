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
public import Twilio_API_Wireless_Types

extension TwilioWirelessContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RatePlans: RatePlans.Interface, Sendable {
        public protocol Interface {
            func list(_ query: TwilioWirelessContracts.API.V1.RatePlans.Request.ListQuery) async throws(Twilio.Wireless.Failure) -> TwilioWirelessContracts.API.V1.RatePlans.Reply.List
            func create(_ request: TwilioWirelessContracts.API.V1.RatePlans.Request.Create) async throws(Twilio.Wireless.Failure) -> Twilio.Wireless.RatePlan
            func get(sid: String) async throws(Twilio.Wireless.Failure) -> Twilio.Wireless.RatePlan
            func update(sid: String, _ request: TwilioWirelessContracts.API.V1.RatePlans.Request.Update) async throws(Twilio.Wireless.Failure) -> Twilio.Wireless.RatePlan
            func delete(sid: String) async throws(Twilio.Wireless.Failure)
        }
    }
}

extension TwilioWirelessContracts.API.V1.RatePlans: HTTP.Interface {}

extension TwilioWirelessContracts.API.V1.RatePlans.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/RatePlans"
        HTTP.Query.form(TwilioWirelessContracts.API.V1.RatePlans.Request.ListQuery.self)
    }
}

extension TwilioWirelessContracts.API.V1.RatePlans.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/RatePlans"
        HTTP.Body.form(TwilioWirelessContracts.API.V1.RatePlans.Request.Create.self)
    }
}

extension TwilioWirelessContracts.API.V1.RatePlans.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/RatePlans"
        \.sid
    }
}

extension TwilioWirelessContracts.API.V1.RatePlans.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/RatePlans"
        \.sid
        HTTP.Body.form(TwilioWirelessContracts.API.V1.RatePlans.Request.Update.self)
    }
}

extension TwilioWirelessContracts.API.V1.RatePlans.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/RatePlans"
        \.sid
    }
}

extension TwilioWirelessContracts.API.V1.RatePlans {
    public enum Request {}
}

extension TwilioWirelessContracts.API.V1.RatePlans.Request {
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

extension TwilioWirelessContracts.API.V1.RatePlans.Request {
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
        @Named("NationalRoamingEnabled")
        public var nationalRoamingEnabled: Bool?
        @Named("InternationalRoaming")
        public var internationalRoaming: [String]?
        @Named("NationalRoamingDataLimit")
        public var nationalRoamingDataLimit: Int64?
        @Named("InternationalRoamingDataLimit")
        public var internationalRoamingDataLimit: Int64?
        @Named("DataLimitStrategy")
        public var dataLimitStrategy: TwilioWirelessContracts.API.V1.RatePlans.Request.Create.DataLimitStrategy?

        public init(
            uniqueName: String? = nil,
            friendlyName: String? = nil,
            dataEnabled: Bool? = nil,
            dataLimit: Int64? = nil,
            dataMetering: String? = nil,
            messagingEnabled: Bool? = nil,
            voiceEnabled: Bool? = nil,
            nationalRoamingEnabled: Bool? = nil,
            internationalRoaming: [String]? = nil,
            nationalRoamingDataLimit: Int64? = nil,
            internationalRoamingDataLimit: Int64? = nil,
            dataLimitStrategy: TwilioWirelessContracts.API.V1.RatePlans.Request.Create.DataLimitStrategy? = nil
        ) {
            self.uniqueName = uniqueName
            self.friendlyName = friendlyName
            self.dataEnabled = dataEnabled
            self.dataLimit = dataLimit
            self.dataMetering = dataMetering
            self.messagingEnabled = messagingEnabled
            self.voiceEnabled = voiceEnabled
            self.nationalRoamingEnabled = nationalRoamingEnabled
            self.internationalRoaming = internationalRoaming
            self.nationalRoamingDataLimit = nationalRoamingDataLimit
            self.internationalRoamingDataLimit = internationalRoamingDataLimit
            self.dataLimitStrategy = dataLimitStrategy
        }
    }
}

extension TwilioWirelessContracts.API.V1.RatePlans.Request {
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

extension TwilioWirelessContracts.API.V1.RatePlans {
    public enum Reply {}
}

extension TwilioWirelessContracts.API.V1.RatePlans.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var ratePlans: [Twilio.Wireless.RatePlan]?
        public var meta: TwilioWirelessContracts.API.V1.RatePlans.Reply.List.Meta?

        public init(ratePlans: [Twilio.Wireless.RatePlan]? = nil, meta: TwilioWirelessContracts.API.V1.RatePlans.Reply.List.Meta? = nil) {
            self.ratePlans = ratePlans
            self.meta = meta
        }
    }
}

extension TwilioWirelessContracts.API.V1.RatePlans.Reply.List {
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

extension TwilioWirelessContracts.API.V1.RatePlans.Request.Create.DataLimitStrategy {
    public var description: String { rawValue }
}

extension TwilioWirelessContracts.API.V1.RatePlans.Request.Create {
    public enum DataLimitStrategy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case block
        case throttle
    }
}
