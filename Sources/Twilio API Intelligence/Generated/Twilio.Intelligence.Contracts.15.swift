public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Twilio_API_Intelligence_Types

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func list(
                id: String,
                _ query: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Versions.Request.ListQuery
            ) async throws(Twilio.Intelligence.Failure) -> TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Versions.Reply.List
            func get(id: String, version: Int64) async throws(Twilio.Intelligence.Failure) -> TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Versions.Reply.Get
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Versions: HTTP.Interface {}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Versions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/ControlPlane/Operators"
        \.id
        "Versions"
        HTTP.Query.form(TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Versions.Request.ListQuery.self)
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Versions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/ControlPlane/Operators"
        \.id
        "Versions"
        \.version
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Versions {
    public enum Request {}
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Versions.Request {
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

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Versions {
    public enum Reply {}
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Versions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var items: [TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Versions.Reply.List.Items]
        public var meta: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Versions.Reply.List.Meta

        public init(
            items: [TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Versions.Reply.List.Items],
            meta: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Versions.Reply.List.Meta
        ) {
            self.items = items
            self.meta = meta
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Versions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var status: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Versions.Reply.Get.Status
        @Named("dateCreated")
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String?
        @Named("displayName")
        public var displayName: String?
        public var description: String?
        public var version: Int64?
        public var author: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Versions.Reply.Get.Author?
        public var prompt: String?
        @Named("outputFormat")
        public var outputFormat: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Versions.Reply.Get.OutputFormat?
        @Named("outputSchema")
        public var outputSchema: JSON?
        @Named("trainingExamples")
        public var trainingExamples: [Twilio.Intelligence.OperatorTrainingExample]?
        public var context: Twilio.Intelligence.OperatorContext?
        public var parameters: [String: Twilio.Intelligence.OperatorParameter]?

        public init(
            status: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Versions.Reply.Get.Status,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String? = nil,
            displayName: String? = nil,
            description: String? = nil,
            version: Int64? = nil,
            author: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Versions.Reply.Get.Author? = nil,
            prompt: String? = nil,
            outputFormat: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Versions.Reply.Get.OutputFormat? = nil,
            outputSchema: JSON? = nil,
            trainingExamples: [Twilio.Intelligence.OperatorTrainingExample]? = nil,
            context: Twilio.Intelligence.OperatorContext? = nil,
            parameters: [String: Twilio.Intelligence.OperatorParameter]? = nil
        ) {
            self.status = status
            self.dateCreated = dateCreated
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

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Versions.Reply.List.Items.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PREVIEW": .preview
            case "ACTIVE": .active
            case "DEPRECATED": .deprecated
            case "RETIRED": .retired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preview: "PREVIEW"
        case .active: "ACTIVE"
        case .deprecated: "DEPRECATED"
        case .retired: "RETIRED"
        case .other(let value): value
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Versions.Reply.List.Items {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case active
        case deprecated
        case retired
        case other(String)
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Versions.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var version: Int64
        public var status: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Versions.Reply.List.Items.Status
        @Named("dateCreated")
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("dateDeprecated")
        public var dateDeprecated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("retirementDate")
        public var retirementDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dateRetired")
        public var dateRetired: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            version: Int64,
            status: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Versions.Reply.List.Items.Status,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            dateDeprecated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            retirementDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateRetired: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.version = version
            self.status = status
            self.dateCreated = dateCreated
            self.dateDeprecated = dateDeprecated
            self.retirementDate = retirementDate
            self.dateRetired = dateRetired
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Versions.Reply.List {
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

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Versions.Reply.Get.Author {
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

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Versions.Reply.Get.OutputFormat {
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

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Versions.Reply.Get.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PREVIEW": .preview
            case "ACTIVE": .active
            case "DEPRECATED": .deprecated
            case "RETIRED": .retired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preview: "PREVIEW"
        case .active: "ACTIVE"
        case .deprecated: "DEPRECATED"
        case .retired: "RETIRED"
        case .other(let value): value
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Versions.Reply.Get {
    public enum Author: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `self`
        case twilio
        case other(String)
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Versions.Reply.Get {
    public enum OutputFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case json
        case classification
        case other(String)
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Versions.Reply.Get {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case active
        case deprecated
        case retired
        case other(String)
    }
}
