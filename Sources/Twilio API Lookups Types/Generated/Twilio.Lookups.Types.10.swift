public import JSON
public import JSON_Macros

extension Twilio.Lookups {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SimSwapInfo: Hashable, Sendable, JSON.Coded {
        public var lastSimSwap: Twilio.Lookups.LastSimSwapInfo?
        public var carrierName: String?
        public var mobileCountryCode: String?
        public var mobileNetworkCode: String?
        public var errorCode: Int64?

        public init(lastSimSwap: Twilio.Lookups.LastSimSwapInfo? = nil, carrierName: String? = nil, mobileCountryCode: String? = nil, mobileNetworkCode: String? = nil, errorCode: Int64? = nil) {
            self.lastSimSwap = lastSimSwap
            self.carrierName = carrierName
            self.mobileCountryCode = mobileCountryCode
            self.mobileNetworkCode = mobileNetworkCode
            self.errorCode = errorCode
        }
    }
}
