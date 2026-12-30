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

extension TwilioFlexContracts.API.V1.PluginService.Plugins {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func list(
                pluginSid: String,
                _ query: TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Request.ListQuery,
                _ headers: TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Request.ListHeaders
            ) async throws(Twilio.Flex.Failure) -> TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Reply.List
            func create(
                pluginSid: String,
                _ headers: TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Request.CreateHeaders,
                _ request: TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Request.Create
            ) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1PluginVersion
            func get(
                pluginSid: String,
                sid: String,
                _ headers: TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Request.GetHeaders
            ) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1PluginVersion
            func archive(
                pluginSid: String,
                sid: String,
                _ headers: TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Request.ArchiveHeaders
            ) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1PluginVersionArchive
        }
    }
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Versions: HTTP.Interface {}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/PluginService/Plugins"
        \.pluginSid
        "Versions"
        HTTP.Query.form(TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Request.ListQuery.self)
        HTTP.Header.record(TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Request.ListHeaders.self)
    }
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/PluginService/Plugins"
        \.pluginSid
        "Versions"
        HTTP.Header.record(TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Request.CreateHeaders.self)
        HTTP.Body.form(TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Request.Create.self)
    }
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/PluginService/Plugins"
        \.pluginSid
        "Versions"
        \.sid
        HTTP.Header.record(TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Request.GetHeaders.self)
    }
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Archive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/PluginService/Plugins"
        \.pluginSid
        "Versions"
        \.sid
        "Archive"
        HTTP.Header.record(TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Request.ArchiveHeaders.self)
    }
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Versions {
    public enum Request {}
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Request {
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

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var flexMetadata: String?

        public init(flexMetadata: String? = nil) {
            self.flexMetadata = flexMetadata
        }
    }
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var flexMetadata: String?

        public init(flexMetadata: String? = nil) {
            self.flexMetadata = flexMetadata
        }
    }
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("Version")
        public var version: String
        @Named("PluginUrl")
        public var pluginUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("Changelog")
        public var changelog: String?
        @Named("Private")
        public var `private`: Bool?
        @Named("CliVersion")
        public var cliVersion: String?
        @Named("ValidateStatus")
        public var validateStatus: String?

        public init(version: String, pluginUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>, changelog: String? = nil, private: Bool? = nil, cliVersion: String? = nil, validateStatus: String? = nil) {
            self.version = version
            self.pluginUrl = pluginUrl
            self.changelog = changelog
            self.`private` = `private`
            self.cliVersion = cliVersion
            self.validateStatus = validateStatus
        }
    }
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var flexMetadata: String?

        public init(flexMetadata: String? = nil) {
            self.flexMetadata = flexMetadata
        }
    }
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Request {
    public struct ArchiveHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var flexMetadata: String?

        public init(flexMetadata: String? = nil) {
            self.flexMetadata = flexMetadata
        }
    }
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Versions {
    public enum Reply {}
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var pluginVersions: [Twilio.Flex.V1PluginVersion]?
        public var meta: TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Reply.List.Meta?

        public init(pluginVersions: [Twilio.Flex.V1PluginVersion]? = nil, meta: TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Reply.List.Meta? = nil) {
            self.pluginVersions = pluginVersions
            self.meta = meta
        }
    }
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Request.ListHeaders {
    public static var names: [String] { ["Flex-Metadata"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(flexMetadata: values.flexMetadata)
    }

    public var values: Values { .init(flexMetadata: flexMetadata) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Flex-Metadata")
        public var flexMetadata: String?

        public init(flexMetadata: String? = nil) {
            self.flexMetadata = flexMetadata
        }
    }
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Reply.List {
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

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Request.CreateHeaders {
    public static var names: [String] { ["Flex-Metadata"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(flexMetadata: values.flexMetadata)
    }

    public var values: Values { .init(flexMetadata: flexMetadata) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Flex-Metadata")
        public var flexMetadata: String?

        public init(flexMetadata: String? = nil) {
            self.flexMetadata = flexMetadata
        }
    }
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Request.GetHeaders {
    public static var names: [String] { ["Flex-Metadata"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(flexMetadata: values.flexMetadata)
    }

    public var values: Values { .init(flexMetadata: flexMetadata) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Flex-Metadata")
        public var flexMetadata: String?

        public init(flexMetadata: String? = nil) {
            self.flexMetadata = flexMetadata
        }
    }
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Request.ArchiveHeaders {
    public static var names: [String] { ["Flex-Metadata"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(flexMetadata: values.flexMetadata)
    }

    public var values: Values { .init(flexMetadata: flexMetadata) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Request.ArchiveHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Flex-Metadata")
        public var flexMetadata: String?

        public init(flexMetadata: String? = nil) {
            self.flexMetadata = flexMetadata
        }
    }
}
