public import JSON
public import JSON_Macros

extension Twilio.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TwilioSchedule: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var title: String
        public var timeSlots: String

        public init(id: String, title: String, timeSlots: String) {
            self.id = id
            self.title = title
            self.timeSlots = timeSlots
        }
    }
}
