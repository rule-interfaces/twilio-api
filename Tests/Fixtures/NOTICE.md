# Notice

The fifty-eight `twilio_*.json` files in this folder are Twilio's descriptions of its API, taken from
https://github.com/twilio/twilio-oai, where they stand in the folder `spec/json` under the same names. The weekly
update takes the newest.

The repository is licensed under the MIT License, Copyright (C) 2023, Twilio, Inc., whose text stands in `LICENSE`
beside them as it stands there. Fifty-six of the files name the Apache License 2.0 as their licence, whose text stands
in `LICENSE-APACHE`. This package is not affiliated with Twilio.

`twilio_voice_v2.json` and `twilio_voice_v3.json` of that folder are not copied.

## Changed

The files are not kept as Twilio publishes them. Their examples hold what may be a real person's telephone number,
name or e-mail address, and identifiers that a secret scanner takes for real ones. `generate` therefore replaces every
string in an example by an invented one, unless it is a value of an enumeration, a date, a short number or a country,
currency or language code. In descriptions it puts an invented telephone number, an `example.com` address or a
placeholder identifier in place of such a value. The profiles ask for this with `anonymized`, and the weekly update
does it on each fetch. Nothing that describes a call is changed.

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
