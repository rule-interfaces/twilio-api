import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Memory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentifierSet: Hashable, Sendable, JSON.Coded {
        @Named("idType")
        public var idType: String
        public var values: [String]

        public init(idType: String, values: [String]) {
            self.idType = idType
            self.values = values
        }
    }
}
