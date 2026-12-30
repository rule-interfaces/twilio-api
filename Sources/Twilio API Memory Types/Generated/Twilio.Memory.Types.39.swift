import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Memory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataMappingFromCloudAppDataSet: Hashable, Sendable, JSON.Coded {
        public let type: Twilio.Memory.DataMappingFromCloudAppDataSet.TypeValue
        @Named("datasetId")
        public var datasetId: String

        public init(datasetId: String) {
            self.datasetId = datasetId
            self.type = .datasetCloudapp
        }

        private init(type: Twilio.Memory.DataMappingFromCloudAppDataSet.TypeValue, datasetId: String) {
            self.type = type
            self.datasetId = datasetId
        }
    }
}

extension Twilio.Memory.DataMappingFromCloudAppDataSet.TypeValue {
    public var description: String { rawValue }
}

extension Twilio.Memory.DataMappingFromCloudAppDataSet {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case datasetCloudapp = "DATASET_CLOUDAPP"
    }
}
