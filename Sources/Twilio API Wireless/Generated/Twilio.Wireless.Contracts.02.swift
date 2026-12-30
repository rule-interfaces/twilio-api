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
    public struct Commands: Commands.Interface, Sendable {
        public protocol Interface {
            func get(sid: String) async throws(Twilio.Wireless.Failure) -> Twilio.Wireless.Command
            func delete(sid: String) async throws(Twilio.Wireless.Failure)
            func list(_ query: TwilioWirelessContracts.API.V1.Commands.Request.ListQuery) async throws(Twilio.Wireless.Failure) -> TwilioWirelessContracts.API.V1.Commands.Reply.List
            func create(_ request: TwilioWirelessContracts.API.V1.Commands.Request.Create) async throws(Twilio.Wireless.Failure) -> Twilio.Wireless.Command
        }
    }
}

extension TwilioWirelessContracts.API.V1.Commands: HTTP.Interface {}

extension TwilioWirelessContracts.API.V1.Commands.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Commands"
        \.sid
    }
}

extension TwilioWirelessContracts.API.V1.Commands.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Commands"
        \.sid
    }
}

extension TwilioWirelessContracts.API.V1.Commands.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Commands"
        HTTP.Query.form(TwilioWirelessContracts.API.V1.Commands.Request.ListQuery.self)
    }
}

extension TwilioWirelessContracts.API.V1.Commands.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Commands"
        HTTP.Body.form(TwilioWirelessContracts.API.V1.Commands.Request.Create.self)
    }
}

extension TwilioWirelessContracts.API.V1.Commands {
    public enum Request {}
}

extension TwilioWirelessContracts.API.V1.Commands.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Sim")
        public var sim: String?
        @Named("Status")
        public var status: TwilioWirelessContracts.API.V1.Commands.Request.ListQuery.Status?
        @Named("Direction")
        public var direction: TwilioWirelessContracts.API.V1.Commands.Request.ListQuery.Direction?
        @Named("Transport")
        public var transport: TwilioWirelessContracts.API.V1.Commands.Request.ListQuery.Transport?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(
            sim: String? = nil,
            status: TwilioWirelessContracts.API.V1.Commands.Request.ListQuery.Status? = nil,
            direction: TwilioWirelessContracts.API.V1.Commands.Request.ListQuery.Direction? = nil,
            transport: TwilioWirelessContracts.API.V1.Commands.Request.ListQuery.Transport? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.sim = sim
            self.status = status
            self.direction = direction
            self.transport = transport
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioWirelessContracts.API.V1.Commands.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("Command")
        public var command: String
        @Named("Sim")
        public var sim: String?
        @Named("CallbackMethod")
        public var callbackMethod: TwilioWirelessContracts.API.V1.Commands.Request.Create.CallbackMethod?
        @Named("CallbackUrl")
        public var callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("CommandMode")
        public var commandMode: TwilioWirelessContracts.API.V1.Commands.Request.Create.CommandMode?
        @Named("IncludeSid")
        public var includeSid: String?
        @Named("DeliveryReceiptRequested")
        public var deliveryReceiptRequested: Bool?

        public init(
            command: String,
            sim: String? = nil,
            callbackMethod: TwilioWirelessContracts.API.V1.Commands.Request.Create.CallbackMethod? = nil,
            callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            commandMode: TwilioWirelessContracts.API.V1.Commands.Request.Create.CommandMode? = nil,
            includeSid: String? = nil,
            deliveryReceiptRequested: Bool? = nil
        ) {
            self.command = command
            self.sim = sim
            self.callbackMethod = callbackMethod
            self.callbackUrl = callbackUrl
            self.commandMode = commandMode
            self.includeSid = includeSid
            self.deliveryReceiptRequested = deliveryReceiptRequested
        }
    }
}

extension TwilioWirelessContracts.API.V1.Commands {
    public enum Reply {}
}

extension TwilioWirelessContracts.API.V1.Commands.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var commands: [Twilio.Wireless.Command]?
        public var meta: TwilioWirelessContracts.API.V1.Commands.Reply.List.Meta?

        public init(commands: [Twilio.Wireless.Command]? = nil, meta: TwilioWirelessContracts.API.V1.Commands.Reply.List.Meta? = nil) {
            self.commands = commands
            self.meta = meta
        }
    }
}

extension TwilioWirelessContracts.API.V1.Commands.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension TwilioWirelessContracts.API.V1.Commands.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension TwilioWirelessContracts.API.V1.Commands.Request.ListQuery.Transport {
    public var description: String { rawValue }
}

extension TwilioWirelessContracts.API.V1.Commands.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queued
        case sent
        case delivered
        case received
        case failed
    }
}

extension TwilioWirelessContracts.API.V1.Commands.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fromSim = "from_sim"
        case toSim = "to_sim"
    }
}

extension TwilioWirelessContracts.API.V1.Commands.Request.ListQuery {
    public enum Transport: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case sms
        case ip
    }
}

extension TwilioWirelessContracts.API.V1.Commands.Reply.List {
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

extension TwilioWirelessContracts.API.V1.Commands.Request.Create.CallbackMethod {
    public var description: String { rawValue }
}

extension TwilioWirelessContracts.API.V1.Commands.Request.Create.CommandMode {
    public var description: String { rawValue }
}

extension TwilioWirelessContracts.API.V1.Commands.Request.Create {
    public enum CallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioWirelessContracts.API.V1.Commands.Request.Create {
    public enum CommandMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case text
        case binary
    }
}
