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

extension TwilioFlexContracts.API.V1.PluginService.Configurations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Plugins: Plugins.Interface, Sendable {
        public protocol Interface {
            func list(
                configurationSid: String,
                _ query: TwilioFlexContracts.API.V1.PluginService.Configurations.Plugins.Request.ListQuery,
                _ headers: TwilioFlexContracts.API.V1.PluginService.Configurations.Plugins.Request.ListHeaders
            ) async throws(Twilio.Flex.Failure) -> TwilioFlexContracts.API.V1.PluginService.Configurations.Plugins.Reply.List
            func get(
                configurationSid: String,
                pluginSid: String,
                _ headers: TwilioFlexContracts.API.V1.PluginService.Configurations.Plugins.Request.GetHeaders
            ) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1PluginConfigurationConfiguredPlugin
        }
    }
}

extension TwilioFlexContracts.API.V1.PluginService.Configurations.Plugins: HTTP.Interface {}

extension TwilioFlexContracts.API.V1.PluginService.Configurations.Plugins.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/PluginService/Configurations"
        \.configurationSid
        "Plugins"
        HTTP.Query.form(TwilioFlexContracts.API.V1.PluginService.Configurations.Plugins.Request.ListQuery.self)
        HTTP.Header.record(TwilioFlexContracts.API.V1.PluginService.Configurations.Plugins.Request.ListHeaders.self)
    }
}

extension TwilioFlexContracts.API.V1.PluginService.Configurations.Plugins.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/PluginService/Configurations"
        \.configurationSid
        "Plugins"
        \.pluginSid
        HTTP.Header.record(TwilioFlexContracts.API.V1.PluginService.Configurations.Plugins.Request.GetHeaders.self)
    }
}

extension TwilioFlexContracts.API.V1.PluginService.Configurations.Plugins {
    public enum Request {}
}

extension TwilioFlexContracts.API.V1.PluginService.Configurations.Plugins.Request {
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

extension TwilioFlexContracts.API.V1.PluginService.Configurations.Plugins.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var flexMetadata: String?

        public init(flexMetadata: String? = nil) {
            self.flexMetadata = flexMetadata
        }
    }
}

extension TwilioFlexContracts.API.V1.PluginService.Configurations.Plugins.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var flexMetadata: String?

        public init(flexMetadata: String? = nil) {
            self.flexMetadata = flexMetadata
        }
    }
}

extension TwilioFlexContracts.API.V1.PluginService.Configurations.Plugins {
    public enum Reply {}
}

extension TwilioFlexContracts.API.V1.PluginService.Configurations.Plugins.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var plugins: [Twilio.Flex.V1PluginConfigurationConfiguredPlugin]?
        public var meta: TwilioFlexContracts.API.V1.PluginService.Configurations.Plugins.Reply.List.Meta?

        public init(plugins: [Twilio.Flex.V1PluginConfigurationConfiguredPlugin]? = nil, meta: TwilioFlexContracts.API.V1.PluginService.Configurations.Plugins.Reply.List.Meta? = nil) {
            self.plugins = plugins
            self.meta = meta
        }
    }
}

extension TwilioFlexContracts.API.V1.PluginService.Configurations.Plugins.Request.ListHeaders {
    public static var names: [String] { ["Flex-Metadata"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(flexMetadata: values.flexMetadata)
    }

    public var values: Values { .init(flexMetadata: flexMetadata) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioFlexContracts.API.V1.PluginService.Configurations.Plugins.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Flex-Metadata")
        public var flexMetadata: String?

        public init(flexMetadata: String? = nil) {
            self.flexMetadata = flexMetadata
        }
    }
}

extension TwilioFlexContracts.API.V1.PluginService.Configurations.Plugins.Reply.List {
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

extension TwilioFlexContracts.API.V1.PluginService.Configurations.Plugins.Request.GetHeaders {
    public static var names: [String] { ["Flex-Metadata"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(flexMetadata: values.flexMetadata)
    }

    public var values: Values { .init(flexMetadata: flexMetadata) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioFlexContracts.API.V1.PluginService.Configurations.Plugins.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Flex-Metadata")
        public var flexMetadata: String?

        public init(flexMetadata: String? = nil) {
            self.flexMetadata = flexMetadata
        }
    }
}
