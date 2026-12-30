import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Memory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TraitGroup: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String
        public var version: Int64
        public var description: String?
        public var traits: [String: Twilio.Memory.TraitGroup.Traits]?

        public init(displayName: String, version: Int64, description: String? = nil, traits: [String: Twilio.Memory.TraitGroup.Traits]? = nil) {
            self.displayName = displayName
            self.version = version
            self.description = description
            self.traits = traits
        }
    }
}

extension Twilio.Memory.TraitGroup.Traits.DataType {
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

extension Twilio.Memory.TraitGroup.Traits {
    public enum DataType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case number
        case boolean
        case array
        case other(String)
    }
}

extension Twilio.Memory.TraitGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Traits: Hashable, Sendable, JSON.Coded {
        @Named("dataType")
        public var dataType: Twilio.Memory.TraitGroup.Traits.DataType
        public var description: String?
        @Named("validationRule")
        public var validationRule: Twilio.Memory.ValidationRule?
        @Named("idTypePromotion")
        public var idTypePromotion: String?

        public init(dataType: Twilio.Memory.TraitGroup.Traits.DataType, description: String? = nil, validationRule: Twilio.Memory.ValidationRule? = nil, idTypePromotion: String? = nil) {
            self.dataType = dataType
            self.description = description
            self.validationRule = validationRule
            self.idTypePromotion = idTypePromotion
        }
    }
}
