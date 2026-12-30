public import Coder
public import Decimal
public import ISO_4217
public import JSON
import JSON_Decimal
import JSON_ISO_4217
public import JSON_Macros

extension Twilio.Supersim {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageRecord: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var simSid: String?
        public var networkSid: String?
        public var fleetSid: String?
        public var isoCountry: String?
        public var period: JSON?
        public var dataUpload: Int64?
        public var dataDownload: Int64?
        public var dataTotal: Int64?
        public var dataTotalBilled: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var billedUnit: Coder::Coder.Text<ISO.`4217`.Code>?

        public init(
            accountSid: String? = nil,
            simSid: String? = nil,
            networkSid: String? = nil,
            fleetSid: String? = nil,
            isoCountry: String? = nil,
            period: JSON? = nil,
            dataUpload: Int64? = nil,
            dataDownload: Int64? = nil,
            dataTotal: Int64? = nil,
            dataTotalBilled: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            billedUnit: Coder::Coder.Text<ISO.`4217`.Code>? = nil
        ) {
            self.accountSid = accountSid
            self.simSid = simSid
            self.networkSid = networkSid
            self.fleetSid = fleetSid
            self.isoCountry = isoCountry
            self.period = period
            self.dataUpload = dataUpload
            self.dataDownload = dataDownload
            self.dataTotal = dataTotal
            self.dataTotalBilled = dataTotalBilled
            self.billedUnit = billedUnit
        }
    }
}
