public import JSON
public import JSON_Macros

extension Twilio.Lookups {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityMatchInfo: Hashable, Sendable, JSON.Coded {
        public var firstNameMatch: String?
        public var lastNameMatch: String?
        public var addressLinesMatch: String?
        public var cityMatch: String?
        public var stateMatch: String?
        public var postalCodeMatch: String?
        public var addressCountryMatch: String?
        public var nationalIdMatch: String?
        public var dateOfBirthMatch: String?
        public var summaryScore: Int32?
        public var errorCode: Int32?
        public var errorMessage: String?

        public init(
            firstNameMatch: String? = nil,
            lastNameMatch: String? = nil,
            addressLinesMatch: String? = nil,
            cityMatch: String? = nil,
            stateMatch: String? = nil,
            postalCodeMatch: String? = nil,
            addressCountryMatch: String? = nil,
            nationalIdMatch: String? = nil,
            dateOfBirthMatch: String? = nil,
            summaryScore: Int32? = nil,
            errorCode: Int32? = nil,
            errorMessage: String? = nil
        ) {
            self.firstNameMatch = firstNameMatch
            self.lastNameMatch = lastNameMatch
            self.addressLinesMatch = addressLinesMatch
            self.cityMatch = cityMatch
            self.stateMatch = stateMatch
            self.postalCodeMatch = postalCodeMatch
            self.addressCountryMatch = addressCountryMatch
            self.nationalIdMatch = nationalIdMatch
            self.dateOfBirthMatch = dateOfBirthMatch
            self.summaryScore = summaryScore
            self.errorCode = errorCode
            self.errorMessage = errorMessage
        }
    }
}
