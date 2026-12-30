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
public import Twilio_API_Intelligence_Types

extension TwilioIntelligenceContracts.API.V3.ControlPlane {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Operators: Operators.Interface, Sendable {
        public protocol Interface {
            var versions: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Versions { get }
            func list(
                _ query: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request.ListQuery
            ) async throws(Twilio.Intelligence.Failure) -> TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.List
            func create(
                _ request: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request.Create
            ) async throws(Twilio.Intelligence.Failure)
                -> HTTP.Reply.Message<TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.CreateHeaders, TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.Create>
            func get(
                id: String
            ) async throws(Twilio.Intelligence.Failure)
                -> HTTP.Reply.Message<TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.GetHeaders, TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.Get>
            func update(
                id: String,
                _ headers: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request.UpdateHeaders,
                _ request: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request.Update
            ) async throws(Twilio.Intelligence.Failure)
                -> HTTP.Reply.Message<TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.UpdateHeaders, TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.Update>
            func delete(id: String) async throws(Twilio.Intelligence.Failure)
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators: HTTP.Interface {}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/ControlPlane/Operators"
        HTTP.Query.form(TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request.ListQuery.self)
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/ControlPlane/Operators"
        HTTP.Body.json(TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.CreateHeaders>,
                HTTP.Reply.JSON<TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.Create.Codec>
            >,
            Twilio.Intelligence.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.Create.coder)
            ),
            or: Twilio.Intelligence.Failure.refusal
        )
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/ControlPlane/Operators"
        \.id
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.GetHeaders>,
                HTTP.Reply.JSON<TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.Get.Codec>
            >,
            Twilio.Intelligence.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.GetHeaders.self),
                HTTP.Reply.JSON(TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.Get.coder)
            ),
            or: Twilio.Intelligence.Failure.refusal
        )
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v3/ControlPlane/Operators"
        \.id
        HTTP.Header.record(TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request.UpdateHeaders.self)
        HTTP.Body.json(TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.UpdateHeaders>,
                HTTP.Reply.JSON<TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.Update.Codec>
            >,
            Twilio.Intelligence.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.UpdateHeaders.self),
                HTTP.Reply.JSON(TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.Update.coder)
            ),
            or: Twilio.Intelligence.Failure.refusal
        )
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/ControlPlane/Operators"
        \.id
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators {
    public enum Request {}
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request {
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

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String
        public var prompt: String
        @Named("outputFormat")
        public var outputFormat: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request.Create.OutputFormat
        public var id: String?
        public var description: String?
        public var version: Int64?
        public var author: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request.Create.Author?
        @Named("outputSchema")
        public var outputSchema: JSON?
        @Named("trainingExamples")
        public var trainingExamples: [Twilio.Intelligence.OperatorTrainingExample]?
        public var context: Twilio.Intelligence.OperatorContext?
        public var parameters: [String: Twilio.Intelligence.OperatorParameter]?

        public init(
            displayName: String,
            prompt: String,
            outputFormat: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request.Create.OutputFormat,
            id: String? = nil,
            description: String? = nil,
            version: Int64? = nil,
            author: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request.Create.Author? = nil,
            outputSchema: JSON? = nil,
            trainingExamples: [Twilio.Intelligence.OperatorTrainingExample]? = nil,
            context: Twilio.Intelligence.OperatorContext? = nil,
            parameters: [String: Twilio.Intelligence.OperatorParameter]? = nil
        ) {
            self.displayName = displayName
            self.prompt = prompt
            self.outputFormat = outputFormat
            self.id = id
            self.description = description
            self.version = version
            self.author = author
            self.outputSchema = outputSchema
            self.trainingExamples = trainingExamples
            self.context = context
            self.parameters = parameters
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String
        public var prompt: String
        @Named("outputFormat")
        public var outputFormat: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request.Update.OutputFormat
        public var id: String?
        public var description: String?
        public var version: Int64?
        public var author: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request.Update.Author?
        @Named("outputSchema")
        public var outputSchema: JSON?
        @Named("trainingExamples")
        public var trainingExamples: [Twilio.Intelligence.OperatorTrainingExample]?
        public var context: Twilio.Intelligence.OperatorContext?
        public var parameters: [String: Twilio.Intelligence.OperatorParameter]?

        public init(
            displayName: String,
            prompt: String,
            outputFormat: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request.Update.OutputFormat,
            id: String? = nil,
            description: String? = nil,
            version: Int64? = nil,
            author: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request.Update.Author? = nil,
            outputSchema: JSON? = nil,
            trainingExamples: [Twilio.Intelligence.OperatorTrainingExample]? = nil,
            context: Twilio.Intelligence.OperatorContext? = nil,
            parameters: [String: Twilio.Intelligence.OperatorParameter]? = nil
        ) {
            self.displayName = displayName
            self.prompt = prompt
            self.outputFormat = outputFormat
            self.id = id
            self.description = description
            self.version = version
            self.author = author
            self.outputSchema = outputSchema
            self.trainingExamples = trainingExamples
            self.context = context
            self.parameters = parameters
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators {
    public enum Reply {}
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var items: [Twilio.Intelligence.LanguageOperator]
        public var meta: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.List.Meta

        public init(items: [Twilio.Intelligence.LanguageOperator], meta: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.List.Meta) {
            self.items = items
            self.meta = meta
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var eTag: Int64?

        public init(eTag: Int64? = nil) {
            self.eTag = eTag
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("displayName")
        public var displayName: String?
        public var description: String?
        public var version: Int64?
        public var author: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.Create.Author?
        public var prompt: String?
        @Named("outputFormat")
        public var outputFormat: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.Create.OutputFormat?
        @Named("outputSchema")
        public var outputSchema: JSON?
        @Named("trainingExamples")
        public var trainingExamples: [Twilio.Intelligence.OperatorTrainingExample]?
        public var context: Twilio.Intelligence.OperatorContext?
        public var parameters: [String: Twilio.Intelligence.OperatorParameter]?

        public init(
            id: String? = nil,
            displayName: String? = nil,
            description: String? = nil,
            version: Int64? = nil,
            author: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.Create.Author? = nil,
            prompt: String? = nil,
            outputFormat: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.Create.OutputFormat? = nil,
            outputSchema: JSON? = nil,
            trainingExamples: [Twilio.Intelligence.OperatorTrainingExample]? = nil,
            context: Twilio.Intelligence.OperatorContext? = nil,
            parameters: [String: Twilio.Intelligence.OperatorParameter]? = nil
        ) {
            self.id = id
            self.displayName = displayName
            self.description = description
            self.version = version
            self.author = author
            self.prompt = prompt
            self.outputFormat = outputFormat
            self.outputSchema = outputSchema
            self.trainingExamples = trainingExamples
            self.context = context
            self.parameters = parameters
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var eTag: Int64?

        public init(eTag: Int64? = nil) {
            self.eTag = eTag
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("displayName")
        public var displayName: String?
        public var description: String?
        public var version: Int64?
        public var author: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.Get.Author?
        public var prompt: String?
        @Named("outputFormat")
        public var outputFormat: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.Get.OutputFormat?
        @Named("outputSchema")
        public var outputSchema: JSON?
        @Named("trainingExamples")
        public var trainingExamples: [Twilio.Intelligence.OperatorTrainingExample]?
        public var context: Twilio.Intelligence.OperatorContext?
        public var parameters: [String: Twilio.Intelligence.OperatorParameter]?

        public init(
            id: String? = nil,
            displayName: String? = nil,
            description: String? = nil,
            version: Int64? = nil,
            author: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.Get.Author? = nil,
            prompt: String? = nil,
            outputFormat: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.Get.OutputFormat? = nil,
            outputSchema: JSON? = nil,
            trainingExamples: [Twilio.Intelligence.OperatorTrainingExample]? = nil,
            context: Twilio.Intelligence.OperatorContext? = nil,
            parameters: [String: Twilio.Intelligence.OperatorParameter]? = nil
        ) {
            self.id = id
            self.displayName = displayName
            self.description = description
            self.version = version
            self.author = author
            self.prompt = prompt
            self.outputFormat = outputFormat
            self.outputSchema = outputSchema
            self.trainingExamples = trainingExamples
            self.context = context
            self.parameters = parameters
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var eTag: Int64?

        public init(eTag: Int64? = nil) {
            self.eTag = eTag
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("displayName")
        public var displayName: String?
        public var description: String?
        public var version: Int64?
        public var author: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.Update.Author?
        public var prompt: String?
        @Named("outputFormat")
        public var outputFormat: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.Update.OutputFormat?
        @Named("outputSchema")
        public var outputSchema: JSON?
        @Named("trainingExamples")
        public var trainingExamples: [Twilio.Intelligence.OperatorTrainingExample]?
        public var context: Twilio.Intelligence.OperatorContext?
        public var parameters: [String: Twilio.Intelligence.OperatorParameter]?

        public init(
            id: String? = nil,
            displayName: String? = nil,
            description: String? = nil,
            version: Int64? = nil,
            author: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.Update.Author? = nil,
            prompt: String? = nil,
            outputFormat: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.Update.OutputFormat? = nil,
            outputSchema: JSON? = nil,
            trainingExamples: [Twilio.Intelligence.OperatorTrainingExample]? = nil,
            context: Twilio.Intelligence.OperatorContext? = nil,
            parameters: [String: Twilio.Intelligence.OperatorParameter]? = nil
        ) {
            self.id = id
            self.displayName = displayName
            self.description = description
            self.version = version
            self.author = author
            self.prompt = prompt
            self.outputFormat = outputFormat
            self.outputSchema = outputSchema
            self.trainingExamples = trainingExamples
            self.context = context
            self.parameters = parameters
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var key: String
        @Named("pageSize")
        public var pageSize: Int64
        @Named("previousToken")
        public var previousToken: String?
        @Named("nextToken")
        public var nextToken: String?

        public init(key: String, pageSize: Int64, previousToken: String? = nil, nextToken: String? = nil) {
            self.key = key
            self.pageSize = pageSize
            self.previousToken = previousToken
            self.nextToken = nextToken
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request.Create.Author {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SELF": .`self`
            case "TWILIO": .twilio
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`self`: "SELF"
        case .twilio: "TWILIO"
        case .other(let value): value
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request.Create.OutputFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TEXT": .text
            case "JSON": .json
            case "CLASSIFICATION": .classification
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "TEXT"
        case .json: "JSON"
        case .classification: "CLASSIFICATION"
        case .other(let value): value
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request.Create {
    public enum Author: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `self`
        case twilio
        case other(String)
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request.Create {
    public enum OutputFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case json
        case classification
        case other(String)
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.CreateHeaders {
    public static var names: [String] { ["ETag"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag)
    }

    public var values: Values { .init(eTag: eTag) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: Int64?

        public init(eTag: Int64? = nil) {
            self.eTag = eTag
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.Create.Author {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SELF": .`self`
            case "TWILIO": .twilio
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`self`: "SELF"
        case .twilio: "TWILIO"
        case .other(let value): value
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.Create.OutputFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TEXT": .text
            case "JSON": .json
            case "CLASSIFICATION": .classification
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "TEXT"
        case .json: "JSON"
        case .classification: "CLASSIFICATION"
        case .other(let value): value
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.Create {
    public enum Author: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `self`
        case twilio
        case other(String)
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.Create {
    public enum OutputFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case json
        case classification
        case other(String)
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.GetHeaders {
    public static var names: [String] { ["ETag"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag)
    }

    public var values: Values { .init(eTag: eTag) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: Int64?

        public init(eTag: Int64? = nil) {
            self.eTag = eTag
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.Get.Author {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SELF": .`self`
            case "TWILIO": .twilio
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`self`: "SELF"
        case .twilio: "TWILIO"
        case .other(let value): value
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.Get.OutputFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TEXT": .text
            case "JSON": .json
            case "CLASSIFICATION": .classification
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "TEXT"
        case .json: "JSON"
        case .classification: "CLASSIFICATION"
        case .other(let value): value
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.Get {
    public enum Author: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `self`
        case twilio
        case other(String)
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.Get {
    public enum OutputFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case json
        case classification
        case other(String)
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request.UpdateHeaders {
    public static var names: [String] { ["If-Match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifMatch: values.ifMatch)
    }

    public var values: Values { .init(ifMatch: ifMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Match")
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request.Update.Author {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SELF": .`self`
            case "TWILIO": .twilio
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`self`: "SELF"
        case .twilio: "TWILIO"
        case .other(let value): value
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request.Update.OutputFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TEXT": .text
            case "JSON": .json
            case "CLASSIFICATION": .classification
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "TEXT"
        case .json: "JSON"
        case .classification: "CLASSIFICATION"
        case .other(let value): value
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request.Update {
    public enum Author: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `self`
        case twilio
        case other(String)
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Request.Update {
    public enum OutputFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case json
        case classification
        case other(String)
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.UpdateHeaders {
    public static var names: [String] { ["ETag"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag)
    }

    public var values: Values { .init(eTag: eTag) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: Int64?

        public init(eTag: Int64? = nil) {
            self.eTag = eTag
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.Update.Author {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SELF": .`self`
            case "TWILIO": .twilio
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`self`: "SELF"
        case .twilio: "TWILIO"
        case .other(let value): value
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.Update.OutputFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TEXT": .text
            case "JSON": .json
            case "CLASSIFICATION": .classification
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "TEXT"
        case .json: "JSON"
        case .classification: "CLASSIFICATION"
        case .other(let value): value
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.Update {
    public enum Author: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `self`
        case twilio
        case other(String)
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Reply.Update {
    public enum OutputFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case json
        case classification
        case other(String)
    }
}
