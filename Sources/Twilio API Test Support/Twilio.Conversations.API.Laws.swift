public import Twilio_API_Conversations

extension Twilio.Conversations.API {
    public enum Laws {}
}

extension Twilio.Conversations.API.Laws {
    public static func reads(_ call: Twilio.Conversations.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Twilio.Conversations.API.router)
    }
}
