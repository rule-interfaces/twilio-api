public import Coder
public import Decimal
public import JSON
import JSON_Decimal
public import JSON_Macros
public import Twilio

extension Twilio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AvailablePhoneNumberMachineToMachine: Hashable, Sendable, JSON.Coded {
        public var friendlyName: String?
        public var phoneNumber: String?
        public var lata: String?
        public var locality: String?
        public var rateCenter: String?
        public var latitude: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var longitude: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var region: String?
        public var postalCode: String?
        public var isoCountry: String?
        public var addressRequirements: String?
        public var beta: Bool?
        public var capabilities: Twilio.AvailablePhoneNumberMachineToMachine.Capabilities?

        public init(
            friendlyName: String? = nil,
            phoneNumber: String? = nil,
            lata: String? = nil,
            locality: String? = nil,
            rateCenter: String? = nil,
            latitude: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            longitude: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            region: String? = nil,
            postalCode: String? = nil,
            isoCountry: String? = nil,
            addressRequirements: String? = nil,
            beta: Bool? = nil,
            capabilities: Twilio.AvailablePhoneNumberMachineToMachine.Capabilities? = nil
        ) {
            self.friendlyName = friendlyName
            self.phoneNumber = phoneNumber
            self.lata = lata
            self.locality = locality
            self.rateCenter = rateCenter
            self.latitude = latitude
            self.longitude = longitude
            self.region = region
            self.postalCode = postalCode
            self.isoCountry = isoCountry
            self.addressRequirements = addressRequirements
            self.beta = beta
            self.capabilities = capabilities
        }
    }
}

extension Twilio.AvailablePhoneNumberMachineToMachine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Capabilities: Hashable, Sendable, JSON.Coded {
        public var mms: Bool?
        public var sms: Bool?
        public var voice: Bool?
        public var fax: Bool?

        public init(mms: Bool? = nil, sms: Bool? = nil, voice: Bool? = nil, fax: Bool? = nil) {
            self.mms = mms
            self.sms = sms
            self.voice = voice
            self.fax = fax
        }
    }
}
