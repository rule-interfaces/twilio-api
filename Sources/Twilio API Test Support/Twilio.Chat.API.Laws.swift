public import Twilio_API_Chat

extension Twilio.Chat.API {
    public enum Laws {}
}

extension Twilio.Chat.API.Laws {
    public static func reads(_ call: Twilio.Chat.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Twilio.Chat.API.router)
    }
}
