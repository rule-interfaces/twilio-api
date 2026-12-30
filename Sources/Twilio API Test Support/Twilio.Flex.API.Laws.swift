public import Twilio_API_Flex

extension Twilio.Flex.API {
    public enum Laws {}
}

extension Twilio.Flex.API.Laws {
    public static func reads(_ call: Twilio.Flex.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Twilio.Flex.API.router)
    }
}
