import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Memory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataMappingList: Hashable, Sendable, JSON.Coded {
        @Named("dataMappings")
        public var dataMappings: [Twilio.Memory.DataMapping]?
        public var meta: Twilio.Memory.Meta?

        public init(dataMappings: [Twilio.Memory.DataMapping]? = nil, meta: Twilio.Memory.Meta? = nil) {
            self.dataMappings = dataMappings
            self.meta = meta
        }
    }
}
