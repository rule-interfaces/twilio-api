public import Twilio_API_Sync

extension Twilio.Sync.API {
    public enum Laws {}
}

extension Twilio.Sync.API.Laws {
    public static func reads(_ call: Twilio.Sync.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Twilio.Sync.API.router)
    }
}
