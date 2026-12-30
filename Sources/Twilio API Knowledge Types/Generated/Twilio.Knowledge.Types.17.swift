public import JSON
public import JSON_Macros

extension Twilio.Knowledge {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OperationResultResourceId: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Twilio.Knowledge.OperationResultResourceId.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .resourceId
        }

        private init(id: String, type: Twilio.Knowledge.OperationResultResourceId.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Twilio.Knowledge.OperationResultResourceId.TypeValue {
    public var description: String { rawValue }
}

extension Twilio.Knowledge.OperationResultResourceId {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case resourceId = "RESOURCE_ID"
    }
}
