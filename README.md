# Capacitor Mute Plugin: Detect Hardware Mute and Ringer State

<a id="capacitor-mute"></a>

Find out if the device is muted before you play sounds in your Capacitor app, so you can show a visual cue instead of a silent alert.

`@capgo/capacitor-mute` is a Capacitor plugin for iOS and Android, usable in Ionic and plain Capacitor apps. It detects the iOS hardware mute switch with AudioToolbox and Android ringer mode with `AudioManager`, with no extra permissions required; it is not available on web.

<a href="https://capgo.app/?ref=plugin_mute"><img src="https://capgo.app/readme-banner.svg?repo=Cap-go/capacitor-mute" alt="Capgo - Build Capacitor apps with AI, ship updates instantly" /></a>

<div align="center">
  <p><b>Capgo</b>: push fixes to your Capacitor users in minutes, build signed iOS and Android apps without a Mac, and roll back in one click.</p>
  <h2><a href="https://capgo.app/register/?ref=plugin_mute">➡️ Get started for free</a></h2>
  <p>14-day unlimited free trial. No credit card required</p>
</div>

> 🤖 **Building with an AI coding agent?** Install [Capgo skills](https://capgo.app/skills/?ref=plugin_mute) so Claude Code, Codex, Cursor, Copilot, or Gemini CLI know how to install and use `@capgo/capacitor-mute` in your Capacitor app: `npx skills add Cap-go/capgo-skills`. Then ask your agent: *"Add @capgo/capacitor-mute to my Capacitor app and wire it up."* [Agent setup guides](https://capgo.app/agents/?ref=plugin_mute) · [Hosted MCP](https://capgo.app/docs/ai/mcp/?ref=plugin_mute)

<p align="center">
  <img src="https://raw.githubusercontent.com/Cap-go/capacitor-mute/main/assets/github-social-preview.png" alt="@capgo/capacitor-mute for Capacitor apps" width="300" />
</p>

## Built and maintained with AI

We build, improve and fix our plugins with heavy use of AI, so issues usually get fixed in under a day and pull requests get feedback the same day. A human still reviews, tests and merges 50+ pull requests daily.

- Most plugin issues get a fix pull request the same day, often within a couple of hours, and are usually resolved in one to two days.
- Every pull request goes through our AI review system, usually within minutes.
- Our AI pre-checks tests, code review, conventions and security, then a human reviews, tests and merges.
- A human, Martin, reviews, tests and merges 50+ pull requests every day.
- In the last 90 days, 95% of plugin issues were resolved.

[Learn more about how we build with AI](https://capgo.app/docs/plugins/ai-engineering/)

## Key features

- **One call**: `isMuted()` returns whether the device is muted.
- **iOS**: detects the hardware mute switch with AudioToolbox.
- **Android**: reads the ringer mode from `AudioManager`.
- **Lightweight**: no permissions needed.
- **Platforms**: iOS and Android. Not available on web.

## Documentation

Read the full [Capacitor Mute plugin documentation](https://capgo.app/docs/plugins/mute/) and [getting started guide](https://capgo.app/docs/plugins/mute/getting-started/) on the Capgo docs.

<a id="compatibility"></a>

## Capacitor version compatibility

On Capacitor 8? See [Migrating from v8 to v9](#migrating-from-v8-to-v9).

| Plugin version | Capacitor compatibility | Maintained |
| -------------- | ----------------------- | ---------- |
| v9.\*.\* | v9.\*.\* | ✅ |
| v8.\*.\* | v8.\*.\* | On demand |
| v7.\*.\*       | v7.\*.\*                | On demand   |
| v6.\*.\*       | v6.\*.\*                | ❌          |
| v5.\*.\*       | v5.\*.\*                | ❌          |

> **Note:** The major version of this plugin follows the major version of Capacitor. Use the version that matches your Capacitor installation (e.g., plugin v9 for Capacitor 9). Only the latest major version is actively maintained.

<a id="install"></a>

## Install the Capacitor Mute plugin

You can use our AI-Assisted Setup to install the plugin. Add the Capgo skills to your AI tool using the following command:

```bash
npx skills add https://github.com/cap-go/capacitor-skills --skill capacitor-plugins
```

Then use the following prompt:

```text
Use the `capacitor-plugins` skill from `cap-go/capacitor-skills` to install the `@capgo/capacitor-mute` plugin in my project.
```

If you prefer Manual Setup, install the plugin by running the following commands and follow the platform-specific instructions below:

```bash
npm install @capgo/capacitor-mute
npx cap sync
```

## Know issue

On IOS with Xcode 14 the lib use under the hood `Mute` is not configured as Apple expect anymore, it's not the only one having the issue as you can see here :
https://github.com/CocoaPods/CocoaPods/issues/8891

Solution:
Replace this to your Podfile:
```ruby
post_install do |installer|
  assertDeploymentTarget(installer)
end
```
By
```ruby
post_install do |installer|
  assertDeploymentTarget(installer)
  installer.pods_project.targets.each do |target|
    if target.respond_to?(:product_type) and target.product_type == "com.apple.product-type.bundle"
      target.build_configurations.each do |config|
          config.build_settings['CODE_SIGNING_ALLOWED'] = 'NO'
      end
    end
  end
end
```
That should solve your issue.
I did open issue in the original repo to see if they can fix it:
https://github.com/akramhussein/Mute/issues/16
If no answer I will add the code directly to capacitor-mute

<a id="migrating-from-v8-to-v9"></a>

## Migrating from v8 to v9

v9 of `@capgo/capacitor-mute` targets Capacitor 9. Update Capacitor and this plugin together, then sync the native projects:

```bash
npm install @capacitor/core@^9.0.0 @capacitor/cli@^9.0.0 @capacitor/ios@^9.0.0 @capacitor/android@^9.0.0 @capgo/capacitor-mute@^9.0.0
npx cap sync
```

Capacitor 9 needs Node.js 24+, iOS 16+ (Xcode 27) and Android minSdk 26 / compileSdk 37. Follow the official [Capacitor 9 update guide](https://capacitorjs.com/docs/updating/9-0) for the app side changes.

No plugin API was removed: the JavaScript API of v9 is the same as v8.

<!-- capgo-related-plugins:start -->
## Related Capgo Plugins

### Need more features? Full-suite Capgo plugins

This plugin is a focused, lightweight package. If you need a broader native feature set in one plugin:

- [`@capgo/capacitor-native-audio`](https://github.com/Cap-go/capacitor-native-audio) ([docs](https://capgo.app/docs/plugins/native-audio/)) — Need more than Handling the iOS hardware mute switch (`ignoreSilent` in `native-audio` vs `isMuted()` detection in `mute`)? `@capgo/capacitor-native-audio` includes this plus Full native audio playback engine, queues, background playback, and routing.
<!-- capgo-related-plugins:end -->

<a id="api"></a>

## Capacitor Mute plugin API

<docgen-index>

* [`isMuted()`](#ismuted)
* [`getPluginVersion()`](#getpluginversion)
* [Interfaces](#interfaces)

</docgen-index>

<docgen-api>
<!--Update the source file JSDoc comments and rerun docgen to update the docs below-->

Capacitor Mute Plugin for detecting device mute status.

### isMuted()

```typescript
isMuted() => Promise<MuteResponse>
```

Check if the device mute switch is enabled.

**Returns:** <code>Promise&lt;<a href="#muteresponse">MuteResponse</a>&gt;</code>

**Since:** 1.0.0

--------------------


### getPluginVersion()

```typescript
getPluginVersion() => Promise<{ version: string; }>
```

Get the native Capacitor plugin version.

**Returns:** <code>Promise&lt;{ version: string; }&gt;</code>

**Since:** 1.0.0

--------------------


### Interfaces


#### MuteResponse

Response from mute status check.

| Prop        | Type                 | Description                              |
| ----------- | -------------------- | ---------------------------------------- |
| **`value`** | <code>boolean</code> | True if device is muted, false otherwise |

</docgen-api>
