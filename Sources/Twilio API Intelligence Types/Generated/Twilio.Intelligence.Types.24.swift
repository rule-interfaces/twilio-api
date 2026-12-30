import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Intelligence {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Participant: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("addressValues")
        public var addressValues: [String]
        public var name: String?
        public var type: String?

        public init(id: String, addressValues: [String], name: String? = nil, type: String? = nil) {
            self.id = id
            self.addressValues = addressValues
            self.name = name
            self.type = type
        }
    }
}
