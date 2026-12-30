import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Memory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataMappingFromWarehouseDataSet: Hashable, Sendable, JSON.Coded {
        public let type: Twilio.Memory.DataMappingFromWarehouseDataSet.TypeValue
        @Named("datasetId")
        public var datasetId: String

        public init(datasetId: String) {
            self.datasetId = datasetId
            self.type = .datasetWarehouse
        }

        private init(type: Twilio.Memory.DataMappingFromWarehouseDataSet.TypeValue, datasetId: String) {
            self.type = type
            self.datasetId = datasetId
        }
    }
}

extension Twilio.Memory.DataMappingFromWarehouseDataSet.TypeValue {
    public var description: String { rawValue }
}

extension Twilio.Memory.DataMappingFromWarehouseDataSet {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case datasetWarehouse = "DATASET_WAREHOUSE"
    }
}
