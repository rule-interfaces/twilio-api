import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Memory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MappingTraitItem: Hashable, Sendable, JSON.Coded {
        public var expression: String
        @Named("traitGroup")
        public var traitGroup: String
        @Named("traitName")
        public var traitName: String

        public init(expression: String, traitGroup: String, traitName: String) {
            self.expression = expression
            self.traitGroup = traitGroup
            self.traitName = traitName
        }
    }
}
