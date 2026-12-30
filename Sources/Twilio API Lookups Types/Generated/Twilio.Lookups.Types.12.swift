public import JSON
public import JSON_Macros

extension Twilio.Lookups {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineTypeIntelligenceInfo: Hashable, Sendable, JSON.Coded {
        public var mobileCountryCode: String?
        public var mobileNetworkCode: String?
        public var carrierName: String?
        public var type: String?
        public var errorCode: Int64?

        public init(mobileCountryCode: String? = nil, mobileNetworkCode: String? = nil, carrierName: String? = nil, type: String? = nil, errorCode: Int64? = nil) {
            self.mobileCountryCode = mobileCountryCode
            self.mobileNetworkCode = mobileNetworkCode
            self.carrierName = carrierName
            self.type = type
            self.errorCode = errorCode
        }
    }
}
