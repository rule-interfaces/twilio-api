public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Verify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Service: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var friendlyName: String?
        public var codeLength: Int64?
        public var lookupEnabled: Bool?
        public var psd2Enabled: Bool?
        public var skipSmsToLandlines: Bool?
        public var dtmfInputRequired: Bool?
        public var ttsName: String?
        public var doNotShareWarningEnabled: Bool?
        public var customCodeEnabled: Bool?
        public var push: JSON?
        public var totp: JSON?
        public var defaultTemplateSid: String?
        public var whatsapp: JSON?
        public var passkeys: JSON?
        public var email: Twilio.Verify.Service.Email?
        public var verifyEventSubscriptionEnabled: Bool?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            friendlyName: String? = nil,
            codeLength: Int64? = nil,
            lookupEnabled: Bool? = nil,
            psd2Enabled: Bool? = nil,
            skipSmsToLandlines: Bool? = nil,
            dtmfInputRequired: Bool? = nil,
            ttsName: String? = nil,
            doNotShareWarningEnabled: Bool? = nil,
            customCodeEnabled: Bool? = nil,
            push: JSON? = nil,
            totp: JSON? = nil,
            defaultTemplateSid: String? = nil,
            whatsapp: JSON? = nil,
            passkeys: JSON? = nil,
            email: Twilio.Verify.Service.Email? = nil,
            verifyEventSubscriptionEnabled: Bool? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.friendlyName = friendlyName
            self.codeLength = codeLength
            self.lookupEnabled = lookupEnabled
            self.psd2Enabled = psd2Enabled
            self.skipSmsToLandlines = skipSmsToLandlines
            self.dtmfInputRequired = dtmfInputRequired
            self.ttsName = ttsName
            self.doNotShareWarningEnabled = doNotShareWarningEnabled
            self.customCodeEnabled = customCodeEnabled
            self.push = push
            self.totp = totp
            self.defaultTemplateSid = defaultTemplateSid
            self.whatsapp = whatsapp
            self.passkeys = passkeys
            self.email = email
            self.verifyEventSubscriptionEnabled = verifyEventSubscriptionEnabled
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.url = url
            self.links = links
        }
    }
}

extension Twilio.Verify.Service {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Email: Hashable, Sendable, JSON.Coded {
        public var from: String?
        public var fromName: String?
        public var templateId: String?

        public init(from: String? = nil, fromName: String? = nil, templateId: String? = nil) {
            self.from = from
            self.fromName = fromName
            self.templateId = templateId
        }
    }
}
