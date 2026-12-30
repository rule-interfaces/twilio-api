import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Intelligence {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LanguageOperator: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("displayName")
        public var displayName: String?
        public var description: String?
        public var version: Int64?
        public var author: Twilio.Intelligence.LanguageOperator.Author?
        public var prompt: String?
        @Named("outputFormat")
        public var outputFormat: Twilio.Intelligence.LanguageOperator.OutputFormat?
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
            author: Twilio.Intelligence.LanguageOperator.Author? = nil,
            prompt: String? = nil,
            outputFormat: Twilio.Intelligence.LanguageOperator.OutputFormat? = nil,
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

extension Twilio.Intelligence.LanguageOperator.Author {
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

extension Twilio.Intelligence.LanguageOperator.OutputFormat {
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

extension Twilio.Intelligence.LanguageOperator {
    public enum Author: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `self`
        case twilio
        case other(String)
    }
}

extension Twilio.Intelligence.LanguageOperator {
    public enum OutputFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case json
        case classification
        case other(String)
    }
}
