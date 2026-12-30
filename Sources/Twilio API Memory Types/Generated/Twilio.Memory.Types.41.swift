public import JSON
public import JSON_Macros

extension Twilio.Memory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OperationResultResourceId: Hashable, Sendable, JSON.Coded {
        public let type: Twilio.Memory.OperationResultResourceId.TypeValue
        public var id: String

        public init(id: String) {
            self.id = id
            self.type = .resourceId
        }

        private init(type: Twilio.Memory.OperationResultResourceId.TypeValue, id: String) {
            self.type = type
            self.id = id
        }
    }
}

extension Twilio.Memory.OperationResultResourceId.TypeValue {
    public var description: String { rawValue }
}

extension Twilio.Memory.OperationResultResourceId {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case resourceId = "RESOURCE_ID"
    }
}
