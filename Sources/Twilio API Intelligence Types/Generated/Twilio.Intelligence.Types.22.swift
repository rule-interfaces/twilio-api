public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Intelligence {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OperatorResultsResponseV1: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("accountId")
        public var accountId: String
        @Named("intelligenceConfiguration")
        public var intelligenceConfiguration: Twilio.Intelligence.IntelligenceConfigurationReference
        @Named("conversationId")
        public var conversationId: String
        public var `operator`: Twilio.Intelligence.OperatorReference
        @Named("dateCreated")
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("referenceIds")
        public var referenceIds: [String]
        @Named("executionDetails")
        public var executionDetails: Twilio.Intelligence.ExecutionDetails
        public var metadata: Twilio.Intelligence.OperatorResultsResponseV1.Metadata
        public var result: Twilio.Intelligence.OperatorResultsResponseV1.Result
        @Named("outputFormat")
        public var outputFormat: String?

        public init(
            id: String,
            accountId: String,
            intelligenceConfiguration: Twilio.Intelligence.IntelligenceConfigurationReference,
            conversationId: String,
            operator: Twilio.Intelligence.OperatorReference,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            referenceIds: [String],
            executionDetails: Twilio.Intelligence.ExecutionDetails,
            metadata: Twilio.Intelligence.OperatorResultsResponseV1.Metadata,
            result: Twilio.Intelligence.OperatorResultsResponseV1.Result,
            outputFormat: String? = nil
        ) {
            self.id = id
            self.accountId = accountId
            self.intelligenceConfiguration = intelligenceConfiguration
            self.conversationId = conversationId
            self.`operator` = `operator`
            self.dateCreated = dateCreated
            self.referenceIds = referenceIds
            self.executionDetails = executionDetails
            self.metadata = metadata
            self.result = result
            self.outputFormat = outputFormat
        }
    }
}

extension Twilio.Intelligence.OperatorResultsResponseV1.Result.Entities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntitiesValue: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var label: String

        public init(text: String, label: String) {
            self.text = text
            self.label = label
        }
    }
}

extension Twilio.Intelligence.OperatorResultsResponseV1.Result {
    public static var coder: Twilio.Intelligence.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Twilio.Intelligence.has(json, ["text"]) { return .text(try Twilio.Intelligence.OperatorResultsResponseV1.Result.Text.coder.parse(json: json)) }
                if json.isObject && Twilio.Intelligence.has(json, ["label"]) { return .label(try Twilio.Intelligence.OperatorResultsResponseV1.Result.Label.coder.parse(json: json)) }
                if json.isObject && Twilio.Intelligence.has(json, ["entities"]) { return .entities(try Twilio.Intelligence.OperatorResultsResponseV1.Result.Entities.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try Twilio.Intelligence.OperatorResultsResponseV1.Result.Text.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .label(let value): try Twilio.Intelligence.OperatorResultsResponseV1.Result.Label.coder.json(value)
                case .entities(let value): try Twilio.Intelligence.OperatorResultsResponseV1.Result.Entities.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Twilio.Intelligence.OperatorResultsResponseV1.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Text: Hashable, Sendable, JSON.Coded {
        public var text: String

        public init(text: String) {
            self.text = text
        }
    }
}

extension Twilio.Intelligence.OperatorResultsResponseV1.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Label: Hashable, Sendable, JSON.Coded {
        public var label: String

        public init(label: String) {
            self.label = label
        }
    }
}

extension Twilio.Intelligence.OperatorResultsResponseV1.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entities: Hashable, Sendable, JSON.Coded {
        public var entities: [Twilio.Intelligence.OperatorResultsResponseV1.Result.Entities.EntitiesValue]

        public init(entities: [Twilio.Intelligence.OperatorResultsResponseV1.Result.Entities.EntitiesValue]) {
            self.entities = entities
        }
    }
}

extension Twilio.Intelligence.OperatorResultsResponseV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var system: Twilio.Intelligence.SystemMetaData

        public init(system: Twilio.Intelligence.SystemMetaData) {
            self.system = system
        }
    }
}

extension Twilio.Intelligence.OperatorResultsResponseV1 {
    public enum Result: Hashable, Sendable, JSON.Coded {
        indirect case text(Twilio.Intelligence.OperatorResultsResponseV1.Result.Text)
        indirect case object(JSON)
        indirect case label(Twilio.Intelligence.OperatorResultsResponseV1.Result.Label)
        indirect case entities(Twilio.Intelligence.OperatorResultsResponseV1.Result.Entities)
        case other(JSON)
    }
}
