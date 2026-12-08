# Native platform-channel contract

The Dart facade is intentionally thin. The iOS and Android plugin adapters must delegate to the canonical Swift and Kotlin SDK clients; do not reimplement link resolution, deferred matching, Install Referrer handling or event transport in Dart.

## Method channel

Channel: `co.lemonsquared.deeplink/methods`

| Method | Arguments | Result |
| --- | --- | --- |
| `initialize` | SDK options map | boolean |
| `start` | none | void |
| `getInitialLink` | none | typed link map or null |
| `handleUrl` | `{ url }` | typed link map or null |
| `track` | `{ name, properties }` | void |

## Event channel

Channel: `co.lemonsquared.deeplink/events`

Emit the same typed link map returned by `getInitialLink` and `handleUrl` whenever the native SDK resolves a link. Ensure stream subscription lifecycle is tied to the native SDK callback and that duplicate links are not emitted twice.

## Behavioural requirements

- Startup and matching must never block Flutter startup.
- The native SDK owns URL validation, matching, retries and direct-link precedence.
- The host Flutter application owns navigation.
- Initial-link retrieval is consume-once.
- Preserve native SDK errors as structured `PlatformException` codes/messages.
- Platform adapters must be tested with fake native SDK providers and mocked transport.

## Distribution dependency gate

Native plugin implementations depend on distributable Swift Package/CocoaPod and Android Maven artifacts. Do not vendor or duplicate SDK source here. The Dart API contract is defined first; platform plugin classes are added once those artifacts are available to resolve and test in plugin builds.
