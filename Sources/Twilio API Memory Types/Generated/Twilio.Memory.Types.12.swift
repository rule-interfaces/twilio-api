import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Memory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ColumnMappingItem: Hashable, Sendable, JSON.Coded {
        @Named("columnName")
        public var columnName: String
        @Named("traitGroup")
        public var traitGroup: String
        @Named("traitName")
        public var traitName: String

        public init(columnName: String, traitGroup: String, traitName: String) {
            self.columnName = columnName
            self.traitGroup = traitGroup
            self.traitName = traitName
        }
    }
}
