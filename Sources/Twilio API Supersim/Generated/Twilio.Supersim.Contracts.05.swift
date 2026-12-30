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
    public struct Fleets: Fleets.Interface, Sendable {
        public protocol Interface {
            func list(_ query: TwilioSupersimContracts.API.V1.Fleets.Request.ListQuery) async throws(Twilio.Supersim.Failure) -> TwilioSupersimContracts.API.V1.Fleets.Reply.List
            func create(_ request: TwilioSupersimContracts.API.V1.Fleets.Request.Create) async throws(Twilio.Supersim.Failure) -> Twilio.Supersim.Fleet
            func get(sid: String) async throws(Twilio.Supersim.Failure) -> Twilio.Supersim.Fleet
            func update(sid: String, _ request: TwilioSupersimContracts.API.V1.Fleets.Request.Update) async throws(Twilio.Supersim.Failure) -> Twilio.Supersim.Fleet
        }
    }
}

extension TwilioSupersimContracts.API.V1.Fleets: HTTP.Interface {}

extension TwilioSupersimContracts.API.V1.Fleets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Fleets"
        HTTP.Query.form(TwilioSupersimContracts.API.V1.Fleets.Request.ListQuery.self)
    }
}

extension TwilioSupersimContracts.API.V1.Fleets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Fleets"
        HTTP.Body.form(TwilioSupersimContracts.API.V1.Fleets.Request.Create.self)
    }
}

extension TwilioSupersimContracts.API.V1.Fleets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Fleets"
        \.sid
    }
}

extension TwilioSupersimContracts.API.V1.Fleets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Fleets"
        \.sid
        HTTP.Body.form(TwilioSupersimContracts.API.V1.Fleets.Request.Update.self)
    }
}

extension TwilioSupersimContracts.API.V1.Fleets {
    public enum Request {}
}

extension TwilioSupersimContracts.API.V1.Fleets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("NetworkAccessProfile")
        public var networkAccessProfile: String?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(networkAccessProfile: String? = nil, pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.networkAccessProfile = networkAccessProfile
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioSupersimContracts.API.V1.Fleets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("NetworkAccessProfile")
        public var networkAccessProfile: String
        @Named("UniqueName")
        public var uniqueName: String?
        @Named("DataEnabled")
        public var dataEnabled: Bool?
        @Named("DataLimit")
        public var dataLimit: Int64?
        @Named("IpCommandsUrl")
        public var ipCommandsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("IpCommandsMethod")
        public var ipCommandsMethod: TwilioSupersimContracts.API.V1.Fleets.Request.Create.IpCommandsMethod?
        @Named("SmsCommandsEnabled")
        public var smsCommandsEnabled: Bool?
        @Named("SmsCommandsUrl")
        public var smsCommandsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("SmsCommandsMethod")
        public var smsCommandsMethod: TwilioSupersimContracts.API.V1.Fleets.Request.Create.SmsCommandsMethod?

        public init(
            networkAccessProfile: String,
            uniqueName: String? = nil,
            dataEnabled: Bool? = nil,
            dataLimit: Int64? = nil,
            ipCommandsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            ipCommandsMethod: TwilioSupersimContracts.API.V1.Fleets.Request.Create.IpCommandsMethod? = nil,
            smsCommandsEnabled: Bool? = nil,
            smsCommandsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            smsCommandsMethod: TwilioSupersimContracts.API.V1.Fleets.Request.Create.SmsCommandsMethod? = nil
        ) {
            self.networkAccessProfile = networkAccessProfile
            self.uniqueName = uniqueName
            self.dataEnabled = dataEnabled
            self.dataLimit = dataLimit
            self.ipCommandsUrl = ipCommandsUrl
            self.ipCommandsMethod = ipCommandsMethod
            self.smsCommandsEnabled = smsCommandsEnabled
            self.smsCommandsUrl = smsCommandsUrl
            self.smsCommandsMethod = smsCommandsMethod
        }
    }
}

extension TwilioSupersimContracts.API.V1.Fleets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("UniqueName")
        public var uniqueName: String?
        @Named("NetworkAccessProfile")
        public var networkAccessProfile: String?
        @Named("IpCommandsUrl")
        public var ipCommandsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("IpCommandsMethod")
        public var ipCommandsMethod: TwilioSupersimContracts.API.V1.Fleets.Request.Update.IpCommandsMethod?
        @Named("SmsCommandsUrl")
        public var smsCommandsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("SmsCommandsMethod")
        public var smsCommandsMethod: TwilioSupersimContracts.API.V1.Fleets.Request.Update.SmsCommandsMethod?
        @Named("DataLimit")
        public var dataLimit: Int64?

        public init(
            uniqueName: String? = nil,
            networkAccessProfile: String? = nil,
            ipCommandsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            ipCommandsMethod: TwilioSupersimContracts.API.V1.Fleets.Request.Update.IpCommandsMethod? = nil,
            smsCommandsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            smsCommandsMethod: TwilioSupersimContracts.API.V1.Fleets.Request.Update.SmsCommandsMethod? = nil,
            dataLimit: Int64? = nil
        ) {
            self.uniqueName = uniqueName
            self.networkAccessProfile = networkAccessProfile
            self.ipCommandsUrl = ipCommandsUrl
            self.ipCommandsMethod = ipCommandsMethod
            self.smsCommandsUrl = smsCommandsUrl
            self.smsCommandsMethod = smsCommandsMethod
            self.dataLimit = dataLimit
        }
    }
}

extension TwilioSupersimContracts.API.V1.Fleets {
    public enum Reply {}
}

extension TwilioSupersimContracts.API.V1.Fleets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var fleets: [Twilio.Supersim.Fleet]?
        public var meta: TwilioSupersimContracts.API.V1.Fleets.Reply.List.Meta?

        public init(fleets: [Twilio.Supersim.Fleet]? = nil, meta: TwilioSupersimContracts.API.V1.Fleets.Reply.List.Meta? = nil) {
            self.fleets = fleets
            self.meta = meta
        }
    }
}

extension TwilioSupersimContracts.API.V1.Fleets.Reply.List {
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

extension TwilioSupersimContracts.API.V1.Fleets.Request.Create.IpCommandsMethod {
    public var description: String { rawValue }
}

extension TwilioSupersimContracts.API.V1.Fleets.Request.Create.SmsCommandsMethod {
    public var description: String { rawValue }
}

extension TwilioSupersimContracts.API.V1.Fleets.Request.Create {
    public enum IpCommandsMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioSupersimContracts.API.V1.Fleets.Request.Create {
    public enum SmsCommandsMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioSupersimContracts.API.V1.Fleets.Request.Update.IpCommandsMethod {
    public var description: String { rawValue }
}

extension TwilioSupersimContracts.API.V1.Fleets.Request.Update.SmsCommandsMethod {
    public var description: String { rawValue }
}

extension TwilioSupersimContracts.API.V1.Fleets.Request.Update {
    public enum IpCommandsMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioSupersimContracts.API.V1.Fleets.Request.Update {
    public enum SmsCommandsMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}
