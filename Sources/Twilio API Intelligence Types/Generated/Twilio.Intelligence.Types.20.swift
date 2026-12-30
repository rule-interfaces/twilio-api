public import JSON
public import JSON_Macros

extension Twilio.Intelligence {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OperatorParameter: Hashable, Sendable, JSON.Coded {
        public var type: Twilio.Intelligence.OperatorParameter.TypeValue
        public var `default`: JSON?
        public var required: Bool?
        public var description: String?

        public init(type: Twilio.Intelligence.OperatorParameter.TypeValue, default: JSON? = nil, required: Bool? = nil, description: String? = nil) {
            self.type = type
            self.`default` = `default`
            self.required = required
            self.description = description
        }
    }
}

extension Twilio.Intelligence.OperatorParameter.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STRING": .string
            case "INTEGER": .integer
            case "NUMBER": .number
            case "BOOLEAN": .boolean
            case "KNOWLEDGE_BASE_AND_SOURCE_IDS": .knowledgeBaseAndSourceIds
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "STRING"
        case .integer: "INTEGER"
        case .number: "NUMBER"
        case .boolean: "BOOLEAN"
        case .knowledgeBaseAndSourceIds: "KNOWLEDGE_BASE_AND_SOURCE_IDS"
        case .other(let value): value
        }
    }
}

extension Twilio.Intelligence.OperatorParameter {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case integer
        case number
        case boolean
        case knowledgeBaseAndSourceIds
        case other(String)
    }
}
