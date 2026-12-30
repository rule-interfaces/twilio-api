# Notice

The fifty-eight `twilio_*.json` files in this folder are Twilio's descriptions of its API, copied from
https://github.com/twilio/twilio-oai at commit `a3e114330c3a` (committed 15 December 2026), where they stand in the
folder `spec/json` under the same names. They were copied on 30 December 2026.

The repository is licensed under the MIT License, Copyright (C) 2023, Twilio, Inc., whose text stands in `LICENSE`
beside them as it stands there. Fifty-six of the files name the Apache License 2.0 as their licence, whose text stands
in `LICENSE-APACHE`. This package is not affiliated with Twilio.

`twilio_voice_v2.json` and `twilio_voice_v3.json` of that folder are not copied.

## Changed

Examples and descriptions that hold what may be a real person's telephone number, name or e-mail address hold an
invented one instead: a number from +1 415 555 0100 on, `Second Supervisor`, `John Doe`, or an address at
`example.com`. Examples of an account's or a key's identifier that GitHub's secret scanner takes for real ones hold
Twilio's own placeholder, `AC` or `SK` with thirty-two times `a`. Nothing that describes a call is changed. The number
of places in each file:

| File | Personal details | Identifiers |
|---|---|---|
| `twilio_accounts_v1.json` | 1 | 0 |
| `twilio_api_v2010.json` | 94 | 0 |
| `twilio_content_v1.json` | 0 | 2 |
| `twilio_content_v2.json` | 0 | 2 |
| `twilio_conversations_v1.json` | 4 | 0 |
| `twilio_flex_v1.json` | 14 | 0 |
| `twilio_iam_v1.json` | 0 | 2 |
| `twilio_insights_v1.json` | 0 | 15 |
| `twilio_lookups_v1.json` | 12 | 0 |
| `twilio_lookups_v2.json` | 43 | 0 |
| `twilio_messaging_v1.json` | 3 | 12 |
| `twilio_numbers_v1.json` | 3 | 4 |
| `twilio_numbers_v2.json` | 10 | 1 |
| `twilio_preview.json` | 12 | 0 |
| `twilio_trusthub_v1.json` | 6 | 0 |
| `twilio_verify_v2.json` | 2 | 0 |

The other files are unchanged.

## Parts

One namespace for each address of the API. The versions of one address stand in one part, joined with the profile's
`also`, and each call begins with its version, as `v1` or `v2`. A type of an address with more than one version has the
version before its name.

| Namespace | Address | Files |
|---|---|---|
| `Twilio.Accounts` | `accounts.twilio.com` | `accounts_v1` |
| `Twilio` | `api.twilio.com` | `api_v2010` |
| `Twilio.Bulkexports` | `bulkexports.twilio.com` | `bulkexports_v1` |
| `Twilio.Chat` | `chat.twilio.com` | `chat_v1`, `chat_v2`, `chat_v3` |
| `Twilio.Content` | `content.twilio.com` | `content_v1`, `content_v2` |
| `Twilio.Conversations` | `conversations.twilio.com` | `conversations_v1`, `conversations_v2` |
| `Twilio.Events` | `events.twilio.com` | `events_v1` |
| `Twilio.Flex` | `flex-api.twilio.com` | `flex_v1`, `flex_v2` |
| `Twilio.Frontline` | `frontline-api.twilio.com` | `frontline_v1` |
| `Twilio.Organizations` | `preview-iam.twilio.com` | `iam_organizations` |
| `Twilio.IAM` | `iam.twilio.com` | `iam_v1` |
| `Twilio.Insights` | `insights.twilio.com` | `insights_v1`, `insights_v2`, `insights_v3` |
| `Twilio.Intelligence` | `intelligence.twilio.com` | `intelligence_v2`, `intelligence_v3` |
| `Twilio.IP.Messaging` | `ip-messaging.twilio.com` | `ip_messaging_v1`, `ip_messaging_v2` |
| `Twilio.Knowledge` | `knowledge.twilio.com` | `knowledge_v1`, `knowledge_v2` |
| `Twilio.Lookups` | `lookups.twilio.com` | `lookups_v1`, `lookups_v2` |
| `Twilio.Marketplace` | `marketplace.twilio.com` | `marketplace_v1` |
| `Twilio.Memory` | `memory.twilio.com` | `memory_v1` |
| `Twilio.Messaging` | `messaging.twilio.com` | `messaging_v1`, `messaging_v2`, `messaging_v3` |
| `Twilio.Monitor` | `monitor.twilio.com` | `monitor_v1`, `monitor_v2` |
| `Twilio.Notify` | `notify.twilio.com` | `notify_v1` |
| `Twilio.Numbers` | `numbers.twilio.com` | `numbers_v1`, `numbers_v2` |
| `Twilio.OAuth` | `oauth.twilio.com` | `oauth_v1`, `oauth_v2` |
| `Twilio.Preview` | `preview.twilio.com` | `preview` |
| `Twilio.Pricing` | `pricing.twilio.com` | `pricing_v1`, `pricing_v2` |
| `Twilio.Proxy` | `proxy.twilio.com` | `proxy_v1` |
| `Twilio.Routes` | `routes.twilio.com` | `routes_v2`, `routes_v3` |
| `Twilio.Serverless` | `serverless.twilio.com` | `serverless_v1` |
| `Twilio.Studio` | `studio.twilio.com` | `studio_v1`, `studio_v2` |
| `Twilio.Supersim` | `supersim.twilio.com` | `supersim_v1` |
| `Twilio.Sync` | `sync.twilio.com` | `sync_v1` |
| `Twilio.Taskrouter` | `taskrouter.twilio.com` | `taskrouter_v1` |
| `Twilio.Trunking` | `trunking.twilio.com` | `trunking_v1` |
| `Twilio.Trusthub` | `trusthub.twilio.com` | `trusthub_v1` |
| `Twilio.Verify` | `verify.twilio.com` | `verify_v2` |
| `Twilio.Video` | `video.twilio.com` | `video_v1` |
| `Twilio.Voice` | `voice.twilio.com` | `voice_v1` |
| `Twilio.Webhooks` | `webhooks.twilio.com` | `webhooks_v1` |
| `Twilio.Wireless` | `wireless.twilio.com` | `wireless_v1` |

## Corrections

The generator reads the descriptions with the corrections of the profiles.

| Correction | Source |
|---|---|
| the parameter of one place has one name, as `AccountSid` for the account, which some addresses call `Sid` (`paths`) | the neighbouring addresses of the same file |
| prices in `Twilio` and `Twilio.Pricing`, `data_total_billed` in `Twilio.Supersim`, the latitude and longitude of an available number, and the two probabilities of an operator result in `Twilio.Intelligence` are decimal numbers in text | the examples of the same files, which give text where the schema says `number` |
| the `Access-Control-*` headers of a reply are left out (`omitted`) | they speak to a browser and not to the caller |

A schema that two versions give one name and two shapes has its version before its name for the later one (`renames`).
