import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_API_Insights_Types

extension TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomFieldMappings: CustomFieldMappings.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Request.ListQuery
            ) async throws(Twilio.Insights.Failure) -> Twilio.Insights.CustomFieldMappingsList
            func create(
                _ request: TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Request.Create
            ) async throws(Twilio.Insights.Failure)
                -> HTTP.Reply.Message<TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Reply.CreateHeaders, Twilio.Insights.CustomFieldMappingResponse>
            func get(
                mappingId: String
            ) async throws(Twilio.Insights.Failure)
                -> HTTP.Reply.Message<TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Reply.GetHeaders, Twilio.Insights.CustomFieldMappingResponse>
            func update(
                mappingId: String,
                _ headers: TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Request.UpdateHeaders,
                _ request: TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Request.Update
            ) async throws(Twilio.Insights.Failure)
                -> HTTP.Reply.Message<TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Reply.UpdateHeaders, Twilio.Insights.CustomFieldMappingResponse>
        }
    }
}

extension TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings: HTTP.Interface {}

extension TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/ControlPlane/ConversationInsights/CustomFieldMappings"
        HTTP.Query.form(TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Request.ListQuery.self)
    }
}

extension TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/ControlPlane/ConversationInsights/CustomFieldMappings"
        HTTP.Body.json(TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Twilio.Insights.CustomFieldMappingResponse.Codec>
            >,
            Twilio.Insights.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Twilio.Insights.CustomFieldMappingResponse.coder)
            ),
            or: Twilio.Insights.Failure.refusal
        )
    }
}

extension TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/ControlPlane/ConversationInsights/CustomFieldMappings"
        \.mappingId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Reply.GetHeaders>,
                HTTP.Reply.JSON<Twilio.Insights.CustomFieldMappingResponse.Codec>
            >,
            Twilio.Insights.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Twilio.Insights.CustomFieldMappingResponse.coder)
            ),
            or: Twilio.Insights.Failure.refusal
        )
    }
}

extension TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/ControlPlane/ConversationInsights/CustomFieldMappings"
        \.mappingId
        HTTP.Header.record(TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Request.UpdateHeaders.self)
        HTTP.Body.json(TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Reply.UpdateHeaders>,
                HTTP.Reply.JSON<Twilio.Insights.CustomFieldMappingResponse.Codec>
            >,
            Twilio.Insights.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Reply.UpdateHeaders.self),
                HTTP.Reply.JSON(Twilio.Insights.CustomFieldMappingResponse.coder)
            ),
            or: Twilio.Insights.Failure.refusal
        )
    }
}

extension TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings {
    public enum Request {}
}

extension TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?

        public init(pageSize: Int64? = nil, pageToken: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}

extension TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let category: TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Request.Create.Category
        public var name: String
        @Named("entityMetadata")
        public var entityMetadata: Twilio.Insights.EntityMetadata
        public var description: String?

        public init(name: String, entityMetadata: Twilio.Insights.EntityMetadata, description: String? = nil) {
            self.name = name
            self.entityMetadata = entityMetadata
            self.description = description
            self.category = .measure
        }

        private init(
            category: TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Request.Create.Category,
            name: String,
            entityMetadata: Twilio.Insights.EntityMetadata,
            description: String?
        ) {
            self.category = category
            self.name = name
            self.entityMetadata = entityMetadata
            self.description = description
        }
    }
}

extension TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("entityMetadata")
        public var entityMetadata: Twilio.Insights.EntityMetadataUpdate?

        public init(entityMetadata: Twilio.Insights.EntityMetadataUpdate? = nil) {
            self.entityMetadata = entityMetadata
        }
    }
}

extension TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings {
    public enum Reply {}
}

extension TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Reply {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Request.Create.Category {
    public var description: String { rawValue }
}

extension TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Request.Create {
    public enum Category: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case measure = "MEASURE"
    }
}

extension TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Reply.CreateHeaders {
    public static var names: [String] { ["ETag"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag)
    }

    public var values: Values { .init(eTag: eTag) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Reply.GetHeaders {
    public static var names: [String] { ["ETag"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag)
    }

    public var values: Values { .init(eTag: eTag) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Request.UpdateHeaders {
    public static var names: [String] { ["If-Match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifMatch: values.ifMatch)
    }

    public var values: Values { .init(ifMatch: ifMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Match")
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Reply.UpdateHeaders {
    public static var names: [String] { ["ETag"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag)
    }

    public var values: Values { .init(eTag: eTag) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Reply.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}
