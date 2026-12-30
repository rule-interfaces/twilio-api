import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Memory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TraitDefinition: Hashable, Sendable, JSON.Coded {
        @Named("dataType")
        public var dataType: Twilio.Memory.TraitDefinition.DataType
        public var description: String?
        @Named("validationRule")
        public var validationRule: Twilio.Memory.ValidationRule?
        @Named("idTypePromotion")
        public var idTypePromotion: String?

        public init(dataType: Twilio.Memory.TraitDefinition.DataType, description: String? = nil, validationRule: Twilio.Memory.ValidationRule? = nil, idTypePromotion: String? = nil) {
            self.dataType = dataType
            self.description = description
            self.validationRule = validationRule
            self.idTypePromotion = idTypePromotion
        }
    }
}

extension Twilio.Memory.TraitDefinition.DataType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STRING": .string
            case "NUMBER": .number
            case "BOOLEAN": .boolean
            case "ARRAY": .array
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "STRING"
        case .number: "NUMBER"
        case .boolean: "BOOLEAN"
        case .array: "ARRAY"
        case .other(let value): value
        }
    }
}

extension Twilio.Memory.TraitDefinition {
    public enum DataType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case number
        case boolean
        case array
        case other(String)
    }
}
