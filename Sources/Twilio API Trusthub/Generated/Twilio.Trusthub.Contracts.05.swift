import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_API_Trusthub_Types

extension TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Initialize: Initialize.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB.Initialize.Request.CreateRequest
            ) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.ComplianceRegistration
            func create(
                registrationId: String,
                _ request: TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB.Initialize.Request.CreateRegistrationId
            ) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.ComplianceRegistration
        }
    }
}

extension TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB.Initialize: HTTP.Interface {}

extension TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB.Initialize.CreateRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/ComplianceInquiries/Registration/RegulatoryCompliance/GB/Initialize"
        HTTP.Body.form(TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB.Initialize.Request.CreateRequest.self)
    }
}

extension TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB.Initialize.CreateRegistrationId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/ComplianceInquiries/Registration"
        \.registrationId
        "RegulatoryCompliance/GB/Initialize"
        HTTP.Body.form(TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB.Initialize.Request.CreateRegistrationId.self)
    }
}

extension TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB.Initialize {
    public enum Request {}
}

extension TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB.Initialize.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateRequest: Hashable, Sendable, Form.Coded {
        @Named("EndUserType")
        public var endUserType: TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB.Initialize.Request.CreateRequest.EndUserType
        @Named("PhoneNumberType")
        public var phoneNumberType: TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB.Initialize.Request.CreateRequest.PhoneNumberType
        @Named("BusinessIdentityType")
        public var businessIdentityType: TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB.Initialize.Request.CreateRequest.BusinessIdentityType?
        @Named("BusinessRegistrationAuthority")
        public var businessRegistrationAuthority:
            TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB.Initialize.Request.CreateRequest.BusinessRegistrationAuthority?
        @Named("BusinessLegalName")
        public var businessLegalName: String?
        @Named("NotificationEmail")
        public var notificationEmail: String?
        @Named("AcceptedNotificationReceipt")
        public var acceptedNotificationReceipt: Bool?
        @Named("BusinessRegistrationNumber")
        public var businessRegistrationNumber: String?
        @Named("BusinessWebsiteUrl")
        public var businessWebsiteUrl: String?
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("AuthorizedRepresentative1FirstName")
        public var authorizedRepresentative1FirstName: String?
        @Named("AuthorizedRepresentative1LastName")
        public var authorizedRepresentative1LastName: String?
        @Named("AuthorizedRepresentative1Phone")
        public var authorizedRepresentative1Phone: String?
        @Named("AuthorizedRepresentative1Email")
        public var authorizedRepresentative1Email: String?
        @Named("AuthorizedRepresentative1DateOfBirth")
        public var authorizedRepresentative1DateOfBirth: String?
        @Named("AddressStreet")
        public var addressStreet: String?
        @Named("AddressStreetSecondary")
        public var addressStreetSecondary: String?
        @Named("AddressCity")
        public var addressCity: String?
        @Named("AddressSubdivision")
        public var addressSubdivision: String?
        @Named("AddressPostalCode")
        public var addressPostalCode: String?
        @Named("AddressCountryCode")
        public var addressCountryCode: String?
        @Named("EmergencyAddressStreet")
        public var emergencyAddressStreet: String?
        @Named("EmergencyAddressStreetSecondary")
        public var emergencyAddressStreetSecondary: String?
        @Named("EmergencyAddressCity")
        public var emergencyAddressCity: String?
        @Named("EmergencyAddressSubdivision")
        public var emergencyAddressSubdivision: String?
        @Named("EmergencyAddressPostalCode")
        public var emergencyAddressPostalCode: String?
        @Named("EmergencyAddressCountryCode")
        public var emergencyAddressCountryCode: String?
        @Named("UseAddressAsEmergencyAddress")
        public var useAddressAsEmergencyAddress: Bool?
        @Named("FileName")
        public var fileName: String?
        @Named("File")
        public var file: String?
        @Named("FirstName")
        public var firstName: String?
        @Named("LastName")
        public var lastName: String?
        @Named("DateOfBirth")
        public var dateOfBirth: String?
        @Named("IndividualEmail")
        public var individualEmail: String?
        @Named("IndividualPhone")
        public var individualPhone: String?
        @Named("IsIsvEmbed")
        public var isIsvEmbed: Bool?
        @Named("IsvRegisteringForSelfOrTenant")
        public var isvRegisteringForSelfOrTenant: String?
        @Named("StatusCallbackUrl")
        public var statusCallbackUrl: String?
        @Named("ThemeSetId")
        public var themeSetId: String?

        @inline(never)
        public init(
            endUserType: TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB.Initialize.Request.CreateRequest.EndUserType,
            phoneNumberType: TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB.Initialize.Request.CreateRequest.PhoneNumberType,
            businessIdentityType: TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB.Initialize.Request.CreateRequest.BusinessIdentityType? = nil,
            businessRegistrationAuthority:
                TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB.Initialize.Request.CreateRequest.BusinessRegistrationAuthority? = nil,
            businessLegalName: String? = nil,
            notificationEmail: String? = nil,
            acceptedNotificationReceipt: Bool? = nil,
            businessRegistrationNumber: String? = nil,
            businessWebsiteUrl: String? = nil,
            friendlyName: String? = nil,
            authorizedRepresentative1FirstName: String? = nil,
            authorizedRepresentative1LastName: String? = nil,
            authorizedRepresentative1Phone: String? = nil,
            authorizedRepresentative1Email: String? = nil,
            authorizedRepresentative1DateOfBirth: String? = nil,
            addressStreet: String? = nil,
            addressStreetSecondary: String? = nil,
            addressCity: String? = nil,
            addressSubdivision: String? = nil,
            addressPostalCode: String? = nil,
            addressCountryCode: String? = nil,
            emergencyAddressStreet: String? = nil,
            emergencyAddressStreetSecondary: String? = nil,
            emergencyAddressCity: String? = nil,
            emergencyAddressSubdivision: String? = nil,
            emergencyAddressPostalCode: String? = nil,
            emergencyAddressCountryCode: String? = nil,
            useAddressAsEmergencyAddress: Bool? = nil,
            fileName: String? = nil,
            file: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            dateOfBirth: String? = nil,
            individualEmail: String? = nil,
            individualPhone: String? = nil,
            isIsvEmbed: Bool? = nil,
            isvRegisteringForSelfOrTenant: String? = nil,
            statusCallbackUrl: String? = nil,
            themeSetId: String? = nil
        ) {
            self.endUserType = endUserType
            self.phoneNumberType = phoneNumberType
            self.businessIdentityType = businessIdentityType
            self.businessRegistrationAuthority = businessRegistrationAuthority
            self.businessLegalName = businessLegalName
            self.notificationEmail = notificationEmail
            self.acceptedNotificationReceipt = acceptedNotificationReceipt
            self.businessRegistrationNumber = businessRegistrationNumber
            self.businessWebsiteUrl = businessWebsiteUrl
            self.friendlyName = friendlyName
            self.authorizedRepresentative1FirstName = authorizedRepresentative1FirstName
            self.authorizedRepresentative1LastName = authorizedRepresentative1LastName
            self.authorizedRepresentative1Phone = authorizedRepresentative1Phone
            self.authorizedRepresentative1Email = authorizedRepresentative1Email
            self.authorizedRepresentative1DateOfBirth = authorizedRepresentative1DateOfBirth
            self.addressStreet = addressStreet
            self.addressStreetSecondary = addressStreetSecondary
            self.addressCity = addressCity
            self.addressSubdivision = addressSubdivision
            self.addressPostalCode = addressPostalCode
            self.addressCountryCode = addressCountryCode
            self.emergencyAddressStreet = emergencyAddressStreet
            self.emergencyAddressStreetSecondary = emergencyAddressStreetSecondary
            self.emergencyAddressCity = emergencyAddressCity
            self.emergencyAddressSubdivision = emergencyAddressSubdivision
            self.emergencyAddressPostalCode = emergencyAddressPostalCode
            self.emergencyAddressCountryCode = emergencyAddressCountryCode
            self.useAddressAsEmergencyAddress = useAddressAsEmergencyAddress
            self.fileName = fileName
            self.file = file
            self.firstName = firstName
            self.lastName = lastName
            self.dateOfBirth = dateOfBirth
            self.individualEmail = individualEmail
            self.individualPhone = individualPhone
            self.isIsvEmbed = isIsvEmbed
            self.isvRegisteringForSelfOrTenant = isvRegisteringForSelfOrTenant
            self.statusCallbackUrl = statusCallbackUrl
            self.themeSetId = themeSetId
        }
    }
}

extension TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB.Initialize.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateRegistrationId: Hashable, Sendable, Form.Coded {
        @Named("IsIsvEmbed")
        public var isIsvEmbed: Bool?
        @Named("ThemeSetId")
        public var themeSetId: String?

        public init(isIsvEmbed: Bool? = nil, themeSetId: String? = nil) {
            self.isIsvEmbed = isIsvEmbed
            self.themeSetId = themeSetId
        }
    }
}

extension TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB.Initialize.Request.CreateRequest.EndUserType {
    public var description: String { rawValue }
}

extension TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB.Initialize.Request.CreateRequest.PhoneNumberType {
    public var description: String { rawValue }
}

extension TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB.Initialize.Request.CreateRequest.BusinessIdentityType {
    public var description: String { rawValue }
}

extension TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB.Initialize.Request.CreateRequest.BusinessRegistrationAuthority {
    public var description: String { rawValue }
}

extension TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB.Initialize.Request.CreateRequest {
    public enum EndUserType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case individual = "Individual"
        case business = "Business"
    }
}

extension TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB.Initialize.Request.CreateRequest {
    public enum PhoneNumberType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case local
        case national
        case mobile
        case tollFree = "toll-free"
    }
}

extension TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB.Initialize.Request.CreateRequest {
    public enum BusinessIdentityType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case directCustomer = "direct_customer"
        case isvResellerOrPartner = "isv_reseller_or_partner"
        case unknown
    }
}

extension TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB.Initialize.Request.CreateRequest {
    public enum BusinessRegistrationAuthority: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ukCrn = "UK:CRN"
        case usEin = "US:EIN"
        case caCbn = "CA:CBN"
        case auAcn = "AU:ACN"
        case other = "Other"
    }
}
