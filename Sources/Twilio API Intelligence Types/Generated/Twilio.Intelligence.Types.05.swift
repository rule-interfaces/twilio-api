public import Coder
public import Decimal
public import IETF_RFC_3986
public import JSON
import JSON_Decimal
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Intelligence {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TranscriptOperatorResult: Hashable, Sendable, JSON.Coded {
        public var operatorType: Twilio.Intelligence.TranscriptOperatorResult.OperatorType?
        public var name: String?
        public var operatorSid: String?
        public var extractMatch: Bool?
        public var matchProbability: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var normalizedResult: String?
        public var utteranceResults: [JSON]?
        public var utteranceMatch: Bool?
        public var predictedLabel: String?
        public var predictedProbability: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var labelProbabilities: JSON?
        public var extractResults: JSON?
        public var textGenerationResults: JSON?
        public var jsonResults: JSON?
        public var transcriptSid: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            operatorType: Twilio.Intelligence.TranscriptOperatorResult.OperatorType? = nil,
            name: String? = nil,
            operatorSid: String? = nil,
            extractMatch: Bool? = nil,
            matchProbability: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            normalizedResult: String? = nil,
            utteranceResults: [JSON]? = nil,
            utteranceMatch: Bool? = nil,
            predictedLabel: String? = nil,
            predictedProbability: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            labelProbabilities: JSON? = nil,
            extractResults: JSON? = nil,
            textGenerationResults: JSON? = nil,
            jsonResults: JSON? = nil,
            transcriptSid: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.operatorType = operatorType
            self.name = name
            self.operatorSid = operatorSid
            self.extractMatch = extractMatch
            self.matchProbability = matchProbability
            self.normalizedResult = normalizedResult
            self.utteranceResults = utteranceResults
            self.utteranceMatch = utteranceMatch
            self.predictedLabel = predictedLabel
            self.predictedProbability = predictedProbability
            self.labelProbabilities = labelProbabilities
            self.extractResults = extractResults
            self.textGenerationResults = textGenerationResults
            self.jsonResults = jsonResults
            self.transcriptSid = transcriptSid
            self.url = url
        }
    }
}

extension Twilio.Intelligence.TranscriptOperatorResult.OperatorType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "conversation-classify": .conversationClassify
            case "utterance-classify": .utteranceClassify
            case "extract": .extract
            case "extract-normalize": .extractNormalize
            case "pii-extract": .piiExtract
            case "text-generation": .textGeneration
            case "json": .json
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .conversationClassify: "conversation-classify"
        case .utteranceClassify: "utterance-classify"
        case .extract: "extract"
        case .extractNormalize: "extract-normalize"
        case .piiExtract: "pii-extract"
        case .textGeneration: "text-generation"
        case .json: "json"
        case .other(let value): value
        }
    }
}

extension Twilio.Intelligence.TranscriptOperatorResult {
    public enum OperatorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case conversationClassify
        case utteranceClassify
        case extract
        case extractNormalize
        case piiExtract
        case textGeneration
        case json
        case other(String)
    }
}
