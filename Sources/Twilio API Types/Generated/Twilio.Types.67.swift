public import Coder
public import Decimal
public import IETF_RFC_3339
public import ISO_4217
public import JSON
import JSON_Decimal
import JSON_IETF_RFC_3339
import JSON_ISO_4217
public import JSON_Macros
public import Twilio

extension Twilio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageRecordLastMonth: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var apiVersion: String?
        public var asOf: String?
        public var category: String?
        public var count: String?
        public var countUnit: String?
        public var description: String?
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var price: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var priceUnit: Coder::Coder.Text<ISO.`4217`.Code>?
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var subresourceUris: JSON?
        public var uri: String?
        public var usage: String?
        public var usageUnit: String?

        public init(
            accountSid: String? = nil,
            apiVersion: String? = nil,
            asOf: String? = nil,
            category: String? = nil,
            count: String? = nil,
            countUnit: String? = nil,
            description: String? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            price: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            priceUnit: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            subresourceUris: JSON? = nil,
            uri: String? = nil,
            usage: String? = nil,
            usageUnit: String? = nil
        ) {
            self.accountSid = accountSid
            self.apiVersion = apiVersion
            self.asOf = asOf
            self.category = category
            self.count = count
            self.countUnit = countUnit
            self.description = description
            self.endDate = endDate
            self.price = price
            self.priceUnit = priceUnit
            self.startDate = startDate
            self.subresourceUris = subresourceUris
            self.uri = uri
            self.usage = usage
            self.usageUnit = usageUnit
        }
    }
}
