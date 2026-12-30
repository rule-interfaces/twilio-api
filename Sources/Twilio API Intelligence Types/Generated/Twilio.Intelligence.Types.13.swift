public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Intelligence {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OperatorType: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var sid: String?
        public var friendlyName: String?
        public var description: String?
        public var docsLink: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var outputType: Twilio.Intelligence.OperatorType.OutputType?
        public var supportedLanguages: [String]?
        public var provider: Twilio.Intelligence.OperatorType.Provider?
        public var availability: Twilio.Intelligence.OperatorType.Availability?
        public var configurable: Bool?
        public var configSchema: JSON?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            name: String? = nil,
            sid: String? = nil,
            friendlyName: String? = nil,
            description: String? = nil,
            docsLink: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            outputType: Twilio.Intelligence.OperatorType.OutputType? = nil,
            supportedLanguages: [String]? = nil,
            provider: Twilio.Intelligence.OperatorType.Provider? = nil,
            availability: Twilio.Intelligence.OperatorType.Availability? = nil,
            configurable: Bool? = nil,
            configSchema: JSON? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.name = name
            self.sid = sid
            self.friendlyName = friendlyName
            self.description = description
            self.docsLink = docsLink
            self.outputType = outputType
            self.supportedLanguages = supportedLanguages
            self.provider = provider
            self.availability = availability
            self.configurable = configurable
            self.configSchema = configSchema
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.url = url
        }
    }
}

extension Twilio.Intelligence.OperatorType.OutputType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text-classification": .textClassification
            case "text-extraction": .textExtraction
            case "text-extraction-normalized": .textExtractionNormalized
            case "text-generation": .textGeneration
            case "json": .json
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .textClassification: "text-classification"
        case .textExtraction: "text-extraction"
        case .textExtractionNormalized: "text-extraction-normalized"
        case .textGeneration: "text-generation"
        case .json: "json"
        case .other(let value): value
        }
    }
}

extension Twilio.Intelligence.OperatorType.Provider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "twilio": .twilio
            case "amazon": .amazon
            case "openai": .openai
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .twilio: "twilio"
        case .amazon: "amazon"
        case .openai: "openai"
        case .other(let value): value
        }
    }
}

extension Twilio.Intelligence.OperatorType.Availability {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "internal": .`internal`
            case "beta": .beta
            case "general-availability": .generalAvailability
            case "retired": .retired
            case "deprecated": .deprecated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`internal`: "internal"
        case .beta: "beta"
        case .generalAvailability: "general-availability"
        case .retired: "retired"
        case .deprecated: "deprecated"
        case .other(let value): value
        }
    }
}

extension Twilio.Intelligence.OperatorType {
    public enum OutputType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case textClassification
        case textExtraction
        case textExtractionNormalized
        case textGeneration
        case json
        case other(String)
    }
}

extension Twilio.Intelligence.OperatorType {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case twilio
        case amazon
        case openai
        case other(String)
    }
}

extension Twilio.Intelligence.OperatorType {
    public enum Availability: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `internal`
        case beta
        case generalAvailability
        case retired
        case deprecated
        case other(String)
    }
}
