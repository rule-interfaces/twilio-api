import JSON
import Testing

@Suite struct `Examples Tests` {}

extension `Examples Tests` {
    @Test(
        arguments: [
            "accounts_v1", "api_v2010", "bulkexports_v1", "chat_v1", "chat_v2", "chat_v3",
            "content_v1", "content_v2", "conversations_v1", "conversations_v2", "events_v1", "flex_v1",
            "flex_v2", "frontline_v1", "iam_organizations", "iam_v1", "insights_v1", "insights_v2",
            "insights_v3", "intelligence_v2", "intelligence_v3", "ip_messaging_v1", "ip_messaging_v2", "knowledge_v1",
            "knowledge_v2", "lookups_v1", "lookups_v2", "marketplace_v1", "memory_v1", "messaging_v1",
            "messaging_v2", "messaging_v3", "monitor_v1", "monitor_v2", "notify_v1", "numbers_v1",
            "numbers_v2", "oauth_v1", "oauth_v2", "preview", "pricing_v1", "pricing_v2",
            "proxy_v1", "routes_v2", "routes_v3", "serverless_v1", "studio_v1", "studio_v2",
            "supersim_v1", "sync_v1", "taskrouter_v1", "trunking_v1", "trusthub_v1", "verify_v2",
            "video_v1", "voice_v1", "webhooks_v1", "wireless_v1",
        ]
    )
    func `every reply Twilio gives as an example is read, and written as it was read`(file: String) throws {
        var lost: [String] = []
        for example in try Examples.all(in: file) {
            guard let reading = Examples.readings[example.schema] else {
                lost.append("\(example.place): \(example.schema) has no reading")
                continue
            }
            do throws(JSON.Error) {
                if try !reading(example.json) { lost.append("\(example.place): written otherwise than read") }
            } catch {
                lost.append("\(example.place): \(error)")
            }
        }
        #expect(lost == [])
    }

    @Test
    func `the examples of a file are found`() throws {
        #expect(try Examples.all(in: "api_v2010").count > 100)
    }
}
