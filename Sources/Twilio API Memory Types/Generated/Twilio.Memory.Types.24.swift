public import JSON
public import JSON_Macros

extension Twilio.Memory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataMappingToTraits: Hashable, Sendable, JSON.Coded {
        public let type: Twilio.Memory.DataMappingToTraits.TypeValue
        public var mappings: [Twilio.Memory.MappingTraitItem]

        public init(mappings: [Twilio.Memory.MappingTraitItem]) {
            self.mappings = mappings
            self.type = .traits
        }

        private init(type: Twilio.Memory.DataMappingToTraits.TypeValue, mappings: [Twilio.Memory.MappingTraitItem]) {
            self.type = type
            self.mappings = mappings
        }
    }
}

extension Twilio.Memory.DataMappingToTraits.TypeValue {
    public var description: String { rawValue }
}

extension Twilio.Memory.DataMappingToTraits {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case traits = "TRAITS"
    }
}
