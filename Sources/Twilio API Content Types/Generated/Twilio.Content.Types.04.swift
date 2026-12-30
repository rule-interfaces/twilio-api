import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Types: Hashable, Sendable, JSON.Coded {
        @Named("twilio/text")
        public var twilioText: Twilio.Content.TwilioText?
        @Named("twilio/media")
        public var twilioMedia: Twilio.Content.TwilioMedia?
        @Named("twilio/location")
        public var twilioLocation: Twilio.Content.TwilioLocation?
        @Named("twilio/list-picker")
        public var twilioListPicker: Twilio.Content.TwilioListPicker?
        @Named("twilio/call-to-action")
        public var twilioCallToAction: Twilio.Content.TwilioCallToAction?
        @Named("twilio/quick-reply")
        public var twilioQuickReply: Twilio.Content.TwilioQuickReply?
        @Named("twilio/card")
        public var twilioCard: Twilio.Content.TwilioCard?
        @Named("twilio/catalog")
        public var twilioCatalog: Twilio.Content.TwilioCatalog?
        @Named("twilio/carousel")
        public var twilioCarousel: Twilio.Content.TwilioCarousel?
        @Named("twilio/flows")
        public var twilioFlows: Twilio.Content.TwilioFlows?
        @Named("twilio/schedule")
        public var twilioSchedule: Twilio.Content.TwilioSchedule?
        @Named("twilio/pay")
        public var twilioPay: Twilio.Content.TwilioPay?
        @Named("whatsapp/card")
        public var whatsappCard: Twilio.Content.WhatsappCard?
        @Named("whatsapp/authentication")
        public var whatsappAuthentication: Twilio.Content.WhatsappAuthentication?
        @Named("whatsapp/flows")
        public var whatsappFlows: Twilio.Content.WhatsappFlows?

        @inline(never)
        public init(
            twilioText: Twilio.Content.TwilioText? = nil,
            twilioMedia: Twilio.Content.TwilioMedia? = nil,
            twilioLocation: Twilio.Content.TwilioLocation? = nil,
            twilioListPicker: Twilio.Content.TwilioListPicker? = nil,
            twilioCallToAction: Twilio.Content.TwilioCallToAction? = nil,
            twilioQuickReply: Twilio.Content.TwilioQuickReply? = nil,
            twilioCard: Twilio.Content.TwilioCard? = nil,
            twilioCatalog: Twilio.Content.TwilioCatalog? = nil,
            twilioCarousel: Twilio.Content.TwilioCarousel? = nil,
            twilioFlows: Twilio.Content.TwilioFlows? = nil,
            twilioSchedule: Twilio.Content.TwilioSchedule? = nil,
            twilioPay: Twilio.Content.TwilioPay? = nil,
            whatsappCard: Twilio.Content.WhatsappCard? = nil,
            whatsappAuthentication: Twilio.Content.WhatsappAuthentication? = nil,
            whatsappFlows: Twilio.Content.WhatsappFlows? = nil
        ) {
            self.twilioText = twilioText
            self.twilioMedia = twilioMedia
            self.twilioLocation = twilioLocation
            self.twilioListPicker = twilioListPicker
            self.twilioCallToAction = twilioCallToAction
            self.twilioQuickReply = twilioQuickReply
            self.twilioCard = twilioCard
            self.twilioCatalog = twilioCatalog
            self.twilioCarousel = twilioCarousel
            self.twilioFlows = twilioFlows
            self.twilioSchedule = twilioSchedule
            self.twilioPay = twilioPay
            self.whatsappCard = whatsappCard
            self.whatsappAuthentication = whatsappAuthentication
            self.whatsappFlows = whatsappFlows
        }
    }
}
