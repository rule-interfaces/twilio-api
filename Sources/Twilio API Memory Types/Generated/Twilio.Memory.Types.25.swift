public import JSON

extension Twilio.Memory {
    public enum DataMappingFromTypes: Hashable, Sendable, JSON.Coded {
        indirect case dataMappingFromIngress(Twilio.Memory.DataMappingFromIngress)
        indirect case dataMappingFromCloudAppDataSet(Twilio.Memory.DataMappingFromCloudAppDataSet)
        indirect case dataMappingFromWarehouseDataSet(Twilio.Memory.DataMappingFromWarehouseDataSet)
        case other(JSON)
    }
}

extension Twilio.Memory.DataMappingFromTypes {
    public static var coder: Twilio.Memory.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("INGRESS") { return .dataMappingFromIngress(try Twilio.Memory.DataMappingFromIngress.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("DATASET_CLOUDAPP") { return .dataMappingFromCloudAppDataSet(try Twilio.Memory.DataMappingFromCloudAppDataSet.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("DATASET_WAREHOUSE") { return .dataMappingFromWarehouseDataSet(try Twilio.Memory.DataMappingFromWarehouseDataSet.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .dataMappingFromIngress(let value): try Twilio.Memory.DataMappingFromIngress.coder.json(value)
                case .dataMappingFromCloudAppDataSet(let value): try Twilio.Memory.DataMappingFromCloudAppDataSet.coder.json(value)
                case .dataMappingFromWarehouseDataSet(let value): try Twilio.Memory.DataMappingFromWarehouseDataSet.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
