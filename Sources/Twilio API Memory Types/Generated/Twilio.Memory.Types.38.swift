public import JSON
public import JSON_Macros

extension Twilio.Memory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataMappingFromIngress: Hashable, Sendable, JSON.Coded {
        public let type: Twilio.Memory.DataMappingFromIngress.TypeValue
        public var columns: [String]

        public init(columns: [String]) {
            self.columns = columns
            self.type = .ingress
        }

        private init(type: Twilio.Memory.DataMappingFromIngress.TypeValue, columns: [String]) {
            self.type = type
            self.columns = columns
        }
    }
}

extension Twilio.Memory.DataMappingFromIngress.TypeValue {
    public var description: String { rawValue }
}

extension Twilio.Memory.DataMappingFromIngress {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ingress = "INGRESS"
    }
}
