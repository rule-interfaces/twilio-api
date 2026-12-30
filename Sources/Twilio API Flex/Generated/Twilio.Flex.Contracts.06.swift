public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_API_Flex_Types

extension TwilioFlexContracts.API.V1.PluginService {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Plugins: Plugins.Interface, Sendable {
        public protocol Interface {
            var versions: TwilioFlexContracts.API.V1.PluginService.Plugins.Versions { get }
            func list(
                _ query: TwilioFlexContracts.API.V1.PluginService.Plugins.Request.ListQuery,
                _ headers: TwilioFlexContracts.API.V1.PluginService.Plugins.Request.ListHeaders
            ) async throws(Twilio.Flex.Failure) -> TwilioFlexContracts.API.V1.PluginService.Plugins.Reply.List
            func create(
                _ headers: TwilioFlexContracts.API.V1.PluginService.Plugins.Request.CreateHeaders,
                _ request: TwilioFlexContracts.API.V1.PluginService.Plugins.Request.Create
            ) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1Plugin
            func get(pluginSid: String, _ headers: TwilioFlexContracts.API.V1.PluginService.Plugins.Request.GetHeaders) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1Plugin
            func update(
                pluginSid: String,
                _ headers: TwilioFlexContracts.API.V1.PluginService.Plugins.Request.UpdateHeaders,
                _ request: TwilioFlexContracts.API.V1.PluginService.Plugins.Request.Update
            ) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1Plugin
            func archive(pluginSid: String, _ headers: TwilioFlexContracts.API.V1.PluginService.Plugins.Request.ArchiveHeaders) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1PluginArchive
        }
    }
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins: HTTP.Interface {}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/PluginService/Plugins"
        HTTP.Query.form(TwilioFlexContracts.API.V1.PluginService.Plugins.Request.ListQuery.self)
        HTTP.Header.record(TwilioFlexContracts.API.V1.PluginService.Plugins.Request.ListHeaders.self)
    }
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/PluginService/Plugins"
        HTTP.Header.record(TwilioFlexContracts.API.V1.PluginService.Plugins.Request.CreateHeaders.self)
        HTTP.Body.form(TwilioFlexContracts.API.V1.PluginService.Plugins.Request.Create.self)
    }
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/PluginService/Plugins"
        \.pluginSid
        HTTP.Header.record(TwilioFlexContracts.API.V1.PluginService.Plugins.Request.GetHeaders.self)
    }
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/PluginService/Plugins"
        \.pluginSid
        HTTP.Header.record(TwilioFlexContracts.API.V1.PluginService.Plugins.Request.UpdateHeaders.self)
        HTTP.Body.form(TwilioFlexContracts.API.V1.PluginService.Plugins.Request.Update.self)
    }
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Archive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/PluginService/Plugins"
        \.pluginSid
        "Archive"
        HTTP.Header.record(TwilioFlexContracts.API.V1.PluginService.Plugins.Request.ArchiveHeaders.self)
    }
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins {
    public enum Request {}
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Request {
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

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var flexMetadata: String?

        public init(flexMetadata: String? = nil) {
            self.flexMetadata = flexMetadata
        }
    }
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var flexMetadata: String?

        public init(flexMetadata: String? = nil) {
            self.flexMetadata = flexMetadata
        }
    }
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("UniqueName")
        public var uniqueName: String
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("Description")
        public var description: String?

        public init(uniqueName: String, friendlyName: String? = nil, description: String? = nil) {
            self.uniqueName = uniqueName
            self.friendlyName = friendlyName
            self.description = description
        }
    }
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var flexMetadata: String?

        public init(flexMetadata: String? = nil) {
            self.flexMetadata = flexMetadata
        }
    }
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var flexMetadata: String?

        public init(flexMetadata: String? = nil) {
            self.flexMetadata = flexMetadata
        }
    }
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("Description")
        public var description: String?

        public init(friendlyName: String? = nil, description: String? = nil) {
            self.friendlyName = friendlyName
            self.description = description
        }
    }
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Request {
    public struct ArchiveHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var flexMetadata: String?

        public init(flexMetadata: String? = nil) {
            self.flexMetadata = flexMetadata
        }
    }
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins {
    public enum Reply {}
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var plugins: [Twilio.Flex.V1Plugin]?
        public var meta: TwilioFlexContracts.API.V1.PluginService.Plugins.Reply.List.Meta?

        public init(plugins: [Twilio.Flex.V1Plugin]? = nil, meta: TwilioFlexContracts.API.V1.PluginService.Plugins.Reply.List.Meta? = nil) {
            self.plugins = plugins
            self.meta = meta
        }
    }
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Request.ListHeaders {
    public static var names: [String] { ["Flex-Metadata"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(flexMetadata: values.flexMetadata)
    }

    public var values: Values { .init(flexMetadata: flexMetadata) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Flex-Metadata")
        public var flexMetadata: String?

        public init(flexMetadata: String? = nil) {
            self.flexMetadata = flexMetadata
        }
    }
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Reply.List {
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

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Request.CreateHeaders {
    public static var names: [String] { ["Flex-Metadata"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(flexMetadata: values.flexMetadata)
    }

    public var values: Values { .init(flexMetadata: flexMetadata) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Flex-Metadata")
        public var flexMetadata: String?

        public init(flexMetadata: String? = nil) {
            self.flexMetadata = flexMetadata
        }
    }
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Request.GetHeaders {
    public static var names: [String] { ["Flex-Metadata"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(flexMetadata: values.flexMetadata)
    }

    public var values: Values { .init(flexMetadata: flexMetadata) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Flex-Metadata")
        public var flexMetadata: String?

        public init(flexMetadata: String? = nil) {
            self.flexMetadata = flexMetadata
        }
    }
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Request.UpdateHeaders {
    public static var names: [String] { ["Flex-Metadata"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(flexMetadata: values.flexMetadata)
    }

    public var values: Values { .init(flexMetadata: flexMetadata) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Flex-Metadata")
        public var flexMetadata: String?

        public init(flexMetadata: String? = nil) {
            self.flexMetadata = flexMetadata
        }
    }
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Request.ArchiveHeaders {
    public static var names: [String] { ["Flex-Metadata"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(flexMetadata: values.flexMetadata)
    }

    public var values: Values { .init(flexMetadata: flexMetadata) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Request.ArchiveHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Flex-Metadata")
        public var flexMetadata: String?

        public init(flexMetadata: String? = nil) {
            self.flexMetadata = flexMetadata
        }
    }
}
