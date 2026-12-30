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
    public struct Commands: Commands.Interface, Sendable {
        public protocol Interface {
            func get(sid: String) async throws(Twilio.Preview.Failure) -> Twilio.Preview.WirelessCommand
            func list(_ query: TwilioPreviewContracts.API.Wireless.Commands.Request.ListQuery) async throws(Twilio.Preview.Failure) -> TwilioPreviewContracts.API.Wireless.Commands.Reply.List
            func create(_ request: TwilioPreviewContracts.API.Wireless.Commands.Request.Create) async throws(Twilio.Preview.Failure) -> Twilio.Preview.WirelessCommand
        }
    }
}

extension TwilioPreviewContracts.API.Wireless.Commands: HTTP.Interface {}

extension TwilioPreviewContracts.API.Wireless.Commands.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "wireless/Commands"
        \.sid
    }
}

extension TwilioPreviewContracts.API.Wireless.Commands.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "wireless/Commands"
        HTTP.Query.form(TwilioPreviewContracts.API.Wireless.Commands.Request.ListQuery.self)
    }
}

extension TwilioPreviewContracts.API.Wireless.Commands.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "wireless/Commands"
        HTTP.Body.form(TwilioPreviewContracts.API.Wireless.Commands.Request.Create.self)
    }
}

extension TwilioPreviewContracts.API.Wireless.Commands {
    public enum Request {}
}

extension TwilioPreviewContracts.API.Wireless.Commands.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Device")
        public var device: String?
        @Named("Sim")
        public var sim: String?
        @Named("Status")
        public var status: String?
        @Named("Direction")
        public var direction: String?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(device: String? = nil, sim: String? = nil, status: String? = nil, direction: String? = nil, pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.device = device
            self.sim = sim
            self.status = status
            self.direction = direction
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioPreviewContracts.API.Wireless.Commands.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("Command")
        public var command: String
        @Named("Device")
        public var device: String?
        @Named("Sim")
        public var sim: String?
        @Named("CallbackMethod")
        public var callbackMethod: String?
        @Named("CallbackUrl")
        public var callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("CommandMode")
        public var commandMode: String?
        @Named("IncludeSid")
        public var includeSid: String?

        public init(
            command: String,
            device: String? = nil,
            sim: String? = nil,
            callbackMethod: String? = nil,
            callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            commandMode: String? = nil,
            includeSid: String? = nil
        ) {
            self.command = command
            self.device = device
            self.sim = sim
            self.callbackMethod = callbackMethod
            self.callbackUrl = callbackUrl
            self.commandMode = commandMode
            self.includeSid = includeSid
        }
    }
}

extension TwilioPreviewContracts.API.Wireless.Commands {
    public enum Reply {}
}

extension TwilioPreviewContracts.API.Wireless.Commands.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var commands: [Twilio.Preview.WirelessCommand]?
        public var meta: TwilioPreviewContracts.API.Wireless.Commands.Reply.List.Meta?

        public init(commands: [Twilio.Preview.WirelessCommand]? = nil, meta: TwilioPreviewContracts.API.Wireless.Commands.Reply.List.Meta? = nil) {
            self.commands = commands
            self.meta = meta
        }
    }
}

extension TwilioPreviewContracts.API.Wireless.Commands.Reply.List {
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
